#!/bin/bash
set -e

type=${1:-}
message=${2:-}

function usage() {
  echo "Usage:"
  echo "./release patch|minor|release 'tag/version message'"
  echo "Example: $ ./release patch 'fixing security issue regarding xss attack in ec2 module'"
  exit 1
}


if [ -z $type ]; then
    echo "Error: please specify type of release (patch/minor/major) as a 1st parameter"
    usage
    exit 1
fi

if [ -z "${message}" ]; then
    echo "Error: please specify the message for the tag as a 2nd parameter"
    usage
    exit 1
fi

if [ ! -z "$(git status --porcelain)" ]; then
  echo "Please commit your changes before running script."
  usage
  exit 1
fi

# commit and tags a new version number change.
bumpversion "${type}" --tag-message "${message}"
echo "New version set to $(cat VERSION)"
