# Bats How-To For Shell Scripters

This document explains how Bats provides for a testing framework, how to look
at the tests you are writing, and get meaningfull reports. It is meant as a
quick-start compendium to the official README.

This applied to 0.4.0 at least.

## Basics

The simplest shell test runs a command line, captures its combined stdout/stderr
streams and tracks its return status. The result of the command does not matter,
as long as it not melted down the local system. 

This is Bats ``run``. With it we can verify our command (or function) 'behaved'
as expected. For example like this:
```shell
run command -o --option args...
test $status -eq 0 -a ${#lines[@]} -eq 0
```

The above should look familiar to anyone able to read Bourne shell. The only
thing new is the ``run`` function where the Bats magic happens. In fact, a
Bats test-suite file is entirely Bash syntax. Except for the test declarations,
which are special lines transformed to Bash function names before execution.

A Bats test-suite basicly looks like this:
```bats

# Bash script here...

@test "Test-Case description; can have $vars" {

  # Bash script here...

}

# Bash script here...

```
You can see how the middle script will end up as a shell-function body. Also
as expected several of these Bats test cases can be put into a file--as long
as their descriptions (function names) are unique.

XXX: New elements are `load`, `setup`, `teardown`, ... listed [[reserved kw here]]
also builtin vars: status, output, lines, BATS_TEST_DESCRIPTION, etc...
XXX: These builtins should be avoided unless ....

## Assertions
Lets get back the most important element of our test case, the assertions. Beign
in shell we can use any true/false command expression to pass or fail a test-case
respectively.
```shell
test $status -eq 0 -a ${#lines[@]} -eq 0
test $status -ne 0 -a ${#lines[@]} -gt 0
```
These two lines are not so much readable, but still understandable shell.
Maybe ``test-ok-empty`` and ``test-not-ok-nonempty`` would have been more
appropiate or readable. It depends on the scope and context. We've seen Bats
provides a few builtins. And we can build customized handlers upon those, or 
new ones in addition.

Being shell script (and having exit-on-error enabled), any scriptline in a test
case is a test.
```bash
eval-x && true || false
```
Ofcourse we will want to keep using ``run``, because it does a little more 
recovery than we'll go into here. We wouldn't want to get our test-script stuck.

``run`` does pose a bit of a problem ofcourse if we want to look variables, ie.
env left by shell functions. Because ``run`` makes a subshell, but this is
common shell command pipeline behaviour. Some small example dealing with libs/vars
will follow, but mostly this is a matter of knowing Bats and choosing helpers.

First we need to clear up the last bit about helpers: how to debug these
assertions and such.

### Diagnostics
You will find that as ``tests``'s fail there is a stack-trace, that shows what
line failed but not with what value. In other words, there are unresolved
variable references:
```
 ✗ Some test-case
    (in test file tests.basts, line 123)
         `test -n "$myvar"' failed
```

Here Bats helps a little with a file at ``$BATS_OUT`` (or output
descriptor #3) that hold diagnostics for a test case. It is discarded normally
after a successful test, but output if the test-case failed.

The diagnostics end up with combined output of the `setup` and `teardown` hooks
as well. So, to log additional lines in between:
```sh
@test ...
  echo "diag 1" >>"$BATS_OUT"
  echo "diag 2" >&3
```

When printed, these lines are headed with the stack-trace output in red on
console print like above, or the same put as diagnostic lines in the TAP report.

### Wrapping it all up
Armed with that knowledge, we can choose and write our own style of unit tests.
We saw any shell goes, as the following very vanilla sh test-case setup should
point out. This uses no additional helpers, setup or teardown at all:
```bats
# Defined elsewhere, ie. myvar.lib.bash
set_myvar() { myvar="$1" ; }

@test "Bourne Shell still rules" {

  diag() { echo "$*" >>$BATS_OUT; }
  fail() { test -z "$1" || diag "Failed: $1" ; false; }

  here=there
  diag "Look $here"
  grep 'Look there' "$BATS_OUT"

  fail "Foo" && {
    false ; # Fail here because expected fail to fail...
  } || {
    diag "OK; Failed err:$?"
    grep -q '^Failed: Foo' "$BATS_OUT"
  }

  #load myvar.lib # See first line
  set_myvar "expected"
  test "$myvar" = "expected" || fail "Unexpected: $myvar"
}
```
Go ahead and run it as Bats script, it is a working testcase.
And not using even Bash syntax, plain old Bourne shell.

OK. depending on what the function is doing this may not be how to implement
a test. Also you can get a lot more out of a test-suite by loading helpers as
single group configuration, and by using setup/teardown.

Here is a better 'harnassed' version without examples:
```bats
load helpers

setup()
{
  lib_load myvar && set_myvar "expected"
}

@test "Bourne Shell still rules" {

  ${BATS_TEST_NAME}_inner()
  {
    echo "$myvar"
  }
  run ${BATS_TEST_NAME}_inner
  test "${lines[*]}" = "expected" || fail "'${lines[*]}' != 'expected'"
}

teardown()
{
  unset myvar
}
```

Its clear the test line deserves a better solution, like ``assert_equal``
from [ztombol/bats-assert](1). To get you started, here is a copy of my
``test/assert.bash`` that you can use to setup a ``helpers.bash``:
```bash
#!/usr/bin/env bash

test -n "$VND_GH_SRC" || VND_GH_SRC=/src/github.com

source $VND_GH_SRC/ztombol/bats-support/load.bash
source $VND_GH_SRC/ztombol/bats-assert/load.bash
source $VND_GH_SRC/ztombol/bats-file/load.bash
```

[1]: /ztombol/bats-assert

### Remaining bits

XXX: see [[loading common helpers]] + links
We can load helpers for our test either for the entire test-suite, bor efore each individual test-case execution using the setup hook.

In conclusion we didn't talk about shell ``trap``'s. Or the ``skip`` directive.
But you should have a pretty good idea what Bats does now.

And maybe where it can improve.

My personal issues:

- XXX: should have builtin ``diag``, and ``-d`` to trigger output (see fork)
- XXX: should have test-case name, number enumeration mode (parse only, like -c; see -l fork)
- XXX: is todo directive already there?
- XXX: there are no templates, no build matrices.
  Eg. cf. Gherkin-style scenario outlines with data tables, nose parameterized test-cases, etc.
- XXX: BATS_PATH, BATS_LOAD_PATH, BATS_HELPER... would be nice to be able to addd ``load`` include dirs to..

One quirk in the syntax, that feels hackable are the arguments after the test
description before the function body. Maybe for storing extra metadata for a pre-
processor or such:
```bats

@test "... (Bats-Test-Description) ..." "x..." "..." "...y" {

  true # No-where are the strings x..-..y interfering with normal Bats
}
```
