package: defaults-release
version: v1
system:
  sandbox_network: "off"
  build_oversubscribe: 1.25
  # Which source a recipe that declares BOTH a git source (source:/tag:) and cached
  # tarball sources (sources:) builds from: "tar" (default — reproducible cached
  # tarballs) or "git" (clone the upstream repo at tag:). A group flips this here to
  # switch its whole stack; a one-off build can override with BITS_SOURCE_MODE.
  # Recipes with only one source form are unaffected. Not hashed itself — the
  # resulting source/tag/commit differences already drive each package's hash.
  source_mode: "tar"
  # The CVMFS layout is in cvmfs.yaml.

env:
  CFLAGS: "-fPIC -g -O2"
  CMAKE_BUILD_TYPE: "RELWITHDEBINFO"
  MACOSX_DEPLOYMENT_TARGET: '14.0'
  ENABLE_IPO: 'OFF'

variables:
  # WHERE a build is published: the CVMFS {release} path segment. `main` is the
  # trunk sentinel — bits resolves the effective value as
  #   explicit non-trunk release (--set release=LCG_NNN) -> working-dir branch -> main
  # and a `main` release collapses the {release}/ segment out of the path, so the
  # default publishes with no release level, as before. export: false keeps a
  # --set of it out of env, and so out of every hash (bar lcg-view, whose
  # version_from: release makes the release its version): where a build goes
  # must not change what is built.
  release:
    value: main
    export: false
  # WHAT is built: lcg.bits' branch, the recipe pool — the release's value unless
  # set (--set lcg_branch=dev, or a PR's branch). Also export: false, but this one
  # does move hashes, through the recipe text it selects. Its value stays the
  # literal "%(release)s" in the variables map; only tag:/version: re-expand it.
  lcg_branch:
    value: "%(release)s"
    export: false
  # stacks.bits' branch: the policy layer (build env, package_family,
  # append_arch). Trunk by default and deliberately NOT the release's — the
  # policy applies to older recipe branches, so a release needs no branch of its
  # own here. The community overlays are the consumers; this file has no
  # stacks.bits override of its own. Moves hashes too: it selects the env: and
  # package_family below.
  stacks_branch:
    value: main
    export: false

requires:
  - lcg.bits

overrides:
  lcg.bits:
    tag: "%(lcg_branch)s"

# Package families — the {family} path segment (…/releases/<release>/<family>/<pkg>/…).
# `bits` assigns each package a family via fnmatch on these lists (first match wins;
# no `default:`, so everything unlisted is an external and its family collapses out
# of the path). This mirrors lcgcmake's directory-based grouping: MCGenerators is
# the set of packages that LIVE in lcgcmake's generators/ tree, NOT the transitive
# dependency closure of generators.sh (that would sweep in shared externals like
# boost/python) nor only its direct requires (that would miss libs pulled in
# transitively, e.g. hepmc3/lhapdf). Names are the exact lcg.bits `package:` values.
package_family:
  MCGenerators:
    - FORM
    - alpgen
    - ampt
    - apfel
    - baurmc
    - cepgen
    - chaplin
    - collier
    - crmc
    - evtgen
    - feynhiggs
    - gosam
    - gosam_contrib
    - hepmcanalysis
    - heputils
    - herwig
    - hijing
    - hoppet
    - hto4l
    - hydjet
    - hydjetcpp        # lcgcmake hydjet++
    - jhu
    - lhapdf
    - looptools
    - madgraph5amc
    - mctester
    - mcutils
    - njet
    - openloops
    - photos
    - photoscpp        # lcgcmake photos++
    - powheg-box-v2
    - professor
    - prophecy4f
    - pyquen
    - pythia6
    - pythia8
    - qd
    - qgraf
    - rapidsim
    - recola
    - recola_SM
    - rivet
    - sherpa
    - starlight
    - superchic
    - syscalc
    - tauola
    - tauolacpp        # lcgcmake tauola++
    - thep8i
    - thepeg
    - vbfnlo
    - yoda
    # LCG_110_ATLAS_5 MCGenerators members, reconciled from the release manifest
    # (LCG_generators_<plat>.txt dir field = ./MCGenerators/<pkg>/...). Without
    # these they classified flat, diverging from the ATLAS release layout.
    - compilebox
    - contur
    - epos4
    - ggvvamp
    - herwig3
    - mcfm
    - nlox
    - pepper_kokkos
    - qqvvamp
    - recola_SM_ATGC_WARSAW
    - SFGen
    - sherpa-openmpi
    # lcgcmake generators with no lcg.bits recipe yet — listed so they classify
    # automatically once a recipe is added:
    - agile
    - herwig++
    - jimmy
---
