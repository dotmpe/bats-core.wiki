TODO: document old branches. Current status for forks/bvb-dev is:

- Added list-only mode (-l/--list; to display names)

But since that is part of:

- Selective test execution (iow. skip unselected tests).

And that is currently solved by ``-f`` there is no PR for this. Tests are not
rebased yet. Also not rebased is old dev downstream.

- ``forks/bvb-dev-2018-09-19``
- ``features/list-names``

- Easier test-diagnostic output.
- Added TODO state for test (in addition to passed/failed/skipped).

----

- [CI test setup](https://travis-ci.org/bvberkum/bats)
- flexible dockerfile [Alpine](https://hub.docker.com/r/bvberkum/alpine-bats)
  and [Debian](https://hub.docker.com/r/bvberkum/debian-bats)
  docker images for testing anything with BATS.
