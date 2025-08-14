import 'dart:io';
import 'dart:math';

void main() {
  while (true) {
    print(
      'seleccione una opcion:\n' +
          '1. velocidad final.\n' +
          '2. promedio de notas\n' +
          '3. partidos de futbol.\n' +
          '4. planilla empleado.\n' +
          '5. hipotenusa.\n' +
          '6.  temperaturas altas\n' +
          '7. salir.\n',
    );
    int? opcion = int.tryParse(stdin.readLineSync()!);
    switch (opcion) {
      case 1:
        //  punto 1

        print('ingrese la Velocidad:');
        int? velocidad = int.tryParse(stdin.readLineSync()!);

        print('ingrese el tiempo:');
        int? tiempo = int.tryParse(stdin.readLineSync()!);

        int resultado = velocidadFinal(velocidad!, tiempo!);
        print(resultado);
        break;

      case 2:

        // punto 2
        print(' Calcular promedio de dos notas');
        print('Ingrese la primera nota: ');
        double nota1 = double.parse(stdin.readLineSync()!);
        print('Ingrese la segunda nota: ');
        double nota2 = double.parse(stdin.readLineSync()!);
        print('ingrese la tercera nota: ');
        double nota3 = double.parse(stdin.readLineSync()!);
        double promedio = promedioFinal(nota1!, nota2!, nota3!);
        print('Promedio: $promedio');
        break;

      case 3:
        //punto 3
        print('Ingrese los partidos ganados:');
        int? ganados = int.tryParse(stdin.readLineSync()!);

        print('Ingrese los partidos perdidos:');
        int? perdidos = int.tryParse(stdin.readLineSync()!);

        print('Ingrese los partidos empatados:');
        int? empatados = int.tryParse(stdin.readLineSync()!);

        if (ganados == null || perdidos == null || empatados == null) {
          print('Error: Por favor ingrese solo números válidos.');
          return;
        }
        int puntaje = totalpartidos(ganados, perdidos, empatados);
        print('partidos ganados: $ganados');
        print('partidos perdidos: $perdidos');
        print('partidos empatados: $empatados');
        print('El puntaje total del equipo es: $puntaje');
        break;

        case 4:
        // punto 4
        print('Ingrese el nombre del empleado:');
        String? nombre = stdin.readLineSync();

        print('Ingrese la cantidad de horas laboradas en el mes:');
        int? horas = int.tryParse(stdin.readLineSync()!);

        print('Ingrese la tarifa por hora:');
        double? tarifa = double.tryParse(stdin.readLineSync()!);

        if (nombre == null || horas == null || tarifa == null) {
          print('Error: entrada inválida.');
          return;
        }

        double total = calcularDevengado(horas, tarifa);

        print('--- Planilla del Empleado ---');
        print('Nombre del empleado: $nombre');
        print('Horas laboradas: $horas');
        print(
          'Total devengado: \$${total.toStringAsFixed(2)}',
        ); //para agrgarle ceros al resultado dependde el numero que ponga

        break;

        case 5:

        //punto 5
        print('Ingrese el valor del cateto a:');
        double? a = double.tryParse(stdin.readLineSync()!);

        print('Ingrese el valor del cateto b:');
        double? b = double.tryParse(stdin.readLineSync()!);

        if (a == null || b == null) {
          print('Error: debe ingresar números válidos.');
          return;
        }

        double h = calcularHipotenusa(a, b);

        print('La hipotenusa del triángulo es: ${h.toStringAsFixed(2)}');

        print(
          '---------------------------------------------------------------',
        );
       break;
       case 6:
        // punto 6

        print('Ingrese la temperatura en grados Celsius:');
        double? celsius = double.tryParse(stdin.readLineSync()!);

        if (celsius == null) {
          print('Error: debe ingresar un número válido.');
          return;
        } // Si el valor es null, se muestra un mensaje de error explicando que el usuario debe ingresar un número válido

        double fahrenheit = convertirAFahrenheit(celsius);

        print('Temperatura en Celsius: $celsius °C');
        print('Temperatura en Fahrenheit: ${fahrenheit.toStringAsFixed(2)} °F');
        break;
        case 7:
        return;
        default:
        print('Opción inválida');
        print('');
        break;

    }
  }
}

//funciones
int suma(int a, int b) {
  return a + b;
}

// 1 punto
int velocidadFinal(int a, int b) {
  return a * b;
}

//2 punto
double promedioFinal(double a, double b, double c) {
  return (a + b + c) / 3;
}

//3 punto
int totalpartidos(int ganados, int perdidos, int empatados) {
  return (ganados * 3) + (empatados * 1);
}

//4 punto
// Función que calcula el total devengado por el empleado
double calcularDevengado(int horas, double tarifa) {
  return horas * tarifa;
}

//punto 5
// Función para calcular la hipotenusa usando la fórmula: H = √(a² + b²)
double calcularHipotenusa(double a, double b) {
  return sqrt(
    pow(a, 2) + pow(b, 2),
  ); // pow eleva el nuemro al cuadrado, sqrt saca la raiz cuadrada del numero anterior
}

//punto 6
// Función para convertir grados Celsius a Fahrenheit
double convertirAFahrenheit(double celsius) {
  return (celsius * 1.8) + 32;
}
