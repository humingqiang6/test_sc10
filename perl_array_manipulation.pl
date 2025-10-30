#!/usr/bin/perl
use strict;
use warnings;
use List::Util qw(shuffle);

# Crear un array de ejemplo
my @array = (1, 2, 3, 4, 5, 6, 7, 8, 9, 10);

# Manipular el array: duplicar cada elemento
@array = map { $_ * 2 } @array;

# Agregar algunos elementos nuevos
push @array, 20, 22, 24;

# Reordenar aleatoriamente el array
@array = shuffle(@array);

# Generar un nombre de archivo aleatorio
my $random_name = "archivo_" . int(rand(10000)) . ".txt";
print "Guardando array en: $random_name\n";

# Abrir archivo y escribir el array
open(my $fh, '>', $random_name) or die "No se puede abrir el archivo '$random_name': $!";
print $fh "Array manipulado:\n";
print $fh join(", ", @array);
print $fh "\n";
close($fh);

print "Archivo guardado exitosamente.\n";
print "Contenido del array: " . join(", ", @array) . "\n";