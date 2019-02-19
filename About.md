# About Bats Wiki

The main Bats README functions as guide and manual, while there are built-in
manuals as well. There is one wiki master, but also one edition for each
user fork repository. And many more branches for 'offline' work on documentation.

Please mind `.githooks` rules, install icefox/git-hooks and then in the checkout
run:
```
git hooks install
```

To maintain some semblance of organisation, and also for inter-wiki/repo linking:

- Enter notable forks here: [[Distributions (versions, forks)]]
- If you intend to use the wiki:

  - Setup the [sidebar interwiki](_Sidebar) and/or [footer](_Footer) appropiately.
  - While this isn't a thing GitHub handles afaics, the ``.gitflow.tab`` file is
    setup as an example for a possible workflow.

- Finally note the '[docs][1]' folder for more info on the GitHub project setup
  beside the '[README][2]'.

[1]: /bats-core/bats-core/tree/master/docs
[2]: /bats-core/bats-core/tree/master/README.md
