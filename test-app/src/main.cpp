#include <iostream>
#include <cstdlib>

int main() {
    // these variables defined under layers/meta-tfpi/recipes-core/base-files/files/tfpi-env.sh
    std::cout << "Hola Mundo desde " << std::getenv("TFPI_ENV") << " v" << std::getenv("TFPI_VERSION") << std::endl;

    return 0;
}
