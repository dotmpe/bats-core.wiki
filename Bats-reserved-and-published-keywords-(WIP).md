This document briefly lists only exceptional variables, and every prerequisite
command, function names.

``bats-core`` consists of a frontend ``bats`` and four plumbing commands.

- bats-exec-suite
- bats-exec-test
- bats-format-tap-stream
- bats-preprocess

All of this depend on only these externals:

  find
  sort

Reserved keywords are prefixed by ``bats_*`` or ``BATS_``, see below and
function listings for exceptions. Some common command names are mocked as
function.

Within each test case these are reserved variable names as well:

- ``$status``
- ``$output``
- ``$lines``

----

Alphabetized functions per file.
```
bats-core
  bats
    abort()
    expand_path()
    find()
    sort()
    usage()
    version()

  bats-exec-suite
    //

  bats-exec-test
    BATS_PERFORM_TEST_CMD()
    bats_capture_stack_trace()
    bats_detect_duplicate_test_case_names()
    bats_error_trap()
    bats_evaluate_preprocessed_source()
    bats_exit_trap()
    bats_extract_line()
    bats_frame_filename()
    bats_frame_function()
    bats_frame_lineno()
    bats_perform_test()
    bats_perform_tests()
    bats_preprocess_source()
    bats_print_failed_command()
    bats_print_stack_trace()
    bats_strip_string()
    bats_teardown_trap()
    bats_trim_filename()
    rm()
    setup()
    teardown()

  bats-format-tap-stream
    advance()
    begin()
    buffer()
    buffer_with_truncation()
    clear_color()
    clear_to_end_of_line()
    fail()
    flush()
    go_to_column()
    log()
    pass()
    set_color()
    skip()
    summary()
    tput()
    update_screen_width()

  bats-preprocess
    bats_encode_test_name()

```

Other keywords: variables:
```sh
$PATH
$PWD
```

Other keywords: internal variables:
```sh
$CI
$OLDPWD

$arg
$arguments
$cmd
$command
$dirname
$file
$filename
$filenames
$flags
$line
$option
$path
$pretty
$recursive
$result
$suite_filename

```
