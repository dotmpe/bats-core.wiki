TODO: show 'owner' and maybe contributors for wiki page

Some code to keep on my wiki fork.

----

Getting a PR ready for Wiki takes a bit of fiddling, here is my workflow
```sh

  git co forks/bvb-pr # 1. Hack hack ...

  # 2. Test with own wiki
  git br -M master master-tmp && git co -b master && git push origin -f master

  # 3a. Repeat step 1-2 like:
  git co forks/bvb-pr && git br -D master
  # Hack, hack 
  git add -u && git ci --amend --no-edit &&
  git co -b master && git push origin -f master

  # 3b. Or restore master once PR is done
  git br -D master && git br -M master-tmp master && git push origin -f master

```

Info on branching (``core`` would track ``bats-core#master``, master is user
main wiki ie. bats-core or fork; see also ``.gitflow.tab``):
```
  git log core...forks/bvb-pr
  git log master...forks/bvb-pr
  git log forks/bvb-pr...forks/bvb-dev

  git log core...forks/bvb-dev
  git log master...forks/bvb-dev
```
