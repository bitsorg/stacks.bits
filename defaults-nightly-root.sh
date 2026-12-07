package: defaults-nightly-root
version: v1
# ROOT nightly: ROOT from git (root_release: master, or a tag such as v6-36-02),
# published as a merged view only, under nightlies/ROOT/{arch}/{release}/{day}.
# Packages keep their shared home; ROOT has its own weekly slot (nightly:).
# Use: --defaults gcc14::dbg::nightly-root
variables:
  root_release: master

system:
  cvmfs_releases_template:    ""
  cvmfs_views_template:       "{prefix}/nightlies/ROOT/{arch}/{release}/{day}/{root_release}"
  # ROOT itself: one slot per release and weekday, replaced a week later (the
  # schedule's "Replace a package at the same path"); its dependencies stay shared.
  nightly:
    packages: [ROOT]
    path: "{prefix}/{arch}/Packages/{pkg}/{version}-{release}-{day}"
    expire_after: 8d  # its builds leave the store a day after the slot is reused

overrides:
  ROOT:
    source: "https://github.com/root-project/root.git"
    version: "%(tag_basename)s"
    tag: "%(root_release)s"
---
