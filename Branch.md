# Utilisation de git


## Les branches

[lien de la vidéo](https://drive.google.com/file/d/1BjZa35cQKXygoHsB-D1kzLFM441GzSow/view?usp=sharing)


| action                   | commande           |
|--------------------------|--------------------|
| check branches           | branch             |
| change branch            | checkout [name]    |
| create branch            | branch [name]      |
| delete branch            | branch -d [name]   |
| create and change branch | checkout -b [name] |

Check branches 
```bash
$ git branch
```

Go to branch [name]
```bash
$ git checkout [name]
```

Create branch [name]
```bash
$ git branch [name]
```

Create and change branch [name]
```bash
$ git checkout -b [name]
```

Delete branch [name] (locally)
```bash
$ git branch -d [name]
```

Delete branch [name] (in the repository)
```bash
$ git push origin --delete [name]
```

> Reapply commits on top of another base tip
```bash
$ git-rebase [name]
```


For example : `git-rebase develop` will "pull" develop into the current branch
More informations : [Stack overflow](https://stackoverflow.com/questions/9587686/easier-way-to-keep-a-git-feature-branch-up-to-date/53874805), [git docs](https://git-scm.com/docs/git-rebase)
