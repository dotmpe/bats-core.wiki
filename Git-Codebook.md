Show contributions for current file version (e.g. author-email and ISO
datetime of commit):
```
git blame "$1" | cut -d' ' -f 1 | sort -u | while read sha1
do
  git show -s --format="%aE %cI" $sha1
done
```

Show all unique contributors for file:
```
git log --reverse -1 --format='%aE' [--follow] <File> | sort -u
```

Show original commiter for page/file:
```
git log -n1 --follow --format='%aE' <File>
```

----

Some code to keep on my wiki fork.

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
