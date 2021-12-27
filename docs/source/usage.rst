Usage
=====

Installation
------------

The current version of the library is compiled using Cangjie
version 0.23.3 (2021-11-23).

Within the ``scientific`` directory, use

.. code-block:: console

    make all

to compile most of the third-party dependencies. The dependency on matplot++
is compiled using

.. code-block:: console

    ./run.sh

This will download matplot++ and build it the first time it runs. Once this is
done, any changes will be built incrementally.

Finally, use

.. code-block:: console

    cpm build

to build the Cangjie package. The resulting executable is ``./bin/main``.
