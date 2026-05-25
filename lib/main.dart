
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ConfirmarAsistencia(),
    );
  }
}

//EJERCICIO 1
class ContadorPuntos extends StatefulWidget {
  const ContadorPuntos({super.key});

  @override
  State<ContadorPuntos> createState() => _ContadorPuntosState();
}

class _ContadorPuntosState extends State<ContadorPuntos> {

  int puntos = 0;
  void sumarPunto() {
    setState(() {
      puntos++;
    });
  }

  void restarPunto() {
    setState(() {
      puntos--;
    });
  }

  void reiniciarPuntos() {
    setState(() {
      puntos = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contador de Puntos'),
        backgroundColor: Colors.cyanAccent,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
           Text('Puntaje Actual: $puntos',style:TextStyle(fontSize: 24),
            ),

            SizedBox(height: 20),
            ElevatedButton(
              onPressed: sumarPunto,
              child: const Text('Sumar Punto'),
            ),
            SizedBox(height: 10),

            ElevatedButton(
              onPressed: restarPunto,
              child: const Text('Restar Punto'),
            ),
            SizedBox(height: 10),

            ElevatedButton(
              onPressed: reiniciarPuntos,
              child: const Text('Reiniciar Puntos'),
            ),
          ],
        ),
      ),
    );
  }
}


//EJERCICIO 2
class Mensaje extends StatefulWidget {
  const Mensaje({super.key});

  @override
  State<Mensaje> createState() => _MensajeState();
}

class _MensajeState extends State<Mensaje> {
  String mensaje = 'Mensajes motivacionales😊';

  void cambiarMensaje1() {
    setState(() {
      mensaje = '¡Sigue adelante, lo estás haciendo genial!💪';
    });
  }

  void cambiarMensaje2() {
    setState(() {
      mensaje = '¡Cada día es una nueva oportunidad para brillar!✨';
    });
  }

  void cambiarMensaje3() {
    setState(() {
      mensaje = '¡Confía en ti mismo, eres capaz de lograrlo!🌟';
    });
  }

  void cambiarMensaje4() {
    setState(() {
      mensaje = '¡No te rindas, el éxito está a la vuelta de la esquina!🚀';
    });
  }
  void reiniciarMensaje() {
    setState(() {
      mensaje = 'Mensajes motivacionales😊';
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mensajes Motivacionales'),
        backgroundColor: Colors.cyanAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(mensaje,style:TextStyle(fontSize: 24, color: Colors.deepPurple),),
            

            SizedBox(height: 20),
            ElevatedButton(
              onPressed: cambiarMensaje1,
              child: const Text('Mensaje 1'),
            ),
            
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: cambiarMensaje2,
              child: const Text('Mensaje 2'),
            ),
            
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: cambiarMensaje3,
              child: const Text('Mensaje 3'),
            ),
            
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: cambiarMensaje4,
              child: const Text('Mensaje 4'),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: reiniciarMensaje,
              child: const Text('🔄 '),
            ),

          ],
        ),
      ),
    );
  }
}


//EJERCICIO 3
class PantallaColores extends StatefulWidget {
  const PantallaColores({super.key});

  @override
  State<PantallaColores> createState() => _PantallaColoresState ();
}

class _PantallaColoresState extends State<PantallaColores> {
   Color colorFondo = Colors.pinkAccent;
   String nombreColor = 'Rosa';

   void cambiarMorado() {
    setState(() {
      colorFondo = Colors.purpleAccent;
      nombreColor = 'Morado';
    });
  }

  void cambiarAzul() {
    setState(() {
      colorFondo = Colors.cyan;
      nombreColor = 'Azul';
    });
  }

  void cambiarVerde() {
    setState(() {
      colorFondo = Colors.greenAccent;
      nombreColor = 'Verde';
    });
  }

  void cambiarAmarillo() {
    setState(() {
      colorFondo = Colors.yellowAccent;
      nombreColor = 'Amarillo';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pantalla de Colores'),
        backgroundColor: Colors.cyanAccent,
        ),  
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Card(
              color: colorFondo,
              elevation: 5,
              child: SizedBox(
                width: 200,
                height: 150,
                child: Center(
                  child: Text(nombreColor,style: TextStyle(fontSize: 24, color: Colors.white),),
                ),
              ),

            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: cambiarMorado,
              child: const Text('Morado'),
            ),

            SizedBox(height: 10),
            ElevatedButton(
              onPressed: cambiarAzul,
              child: const Text('Azul'),
            ),

            SizedBox(height: 10),
            ElevatedButton(
              onPressed: cambiarVerde,
              child: const Text('Verde'),
            ),

            SizedBox(height: 10),
            ElevatedButton(
              onPressed: cambiarAmarillo,
              child: const Text('Amarillo'),
            ),

          ],
        ),
      ),
    );
  }
}

//EJERCICIO 4
class MostrarInformacion extends StatefulWidget {
  const MostrarInformacion({super.key});

  @override
  State<MostrarInformacion> createState() => _MostrarInformacionState();
}

class _MostrarInformacionState extends State<MostrarInformacion> {
  bool mostrarTexto = true;
  void cambiarTexto() {
    setState(() {
      mostrarTexto = !mostrarTexto;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Información sobre Flutter"),
        backgroundColor: Colors.deepPurpleAccent,
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          
          children: [
            Text("¿Qué es Flutter?", style: TextStyle(color: const Color.fromARGB(255, 0, 0, 0), 
              fontSize: 24, fontWeight: FontWeight.bold),),
             
              SizedBox(height: 20),
               ElevatedButton(
              onPressed: cambiarTexto, 
              child: Text(mostrarTexto ? "Ocultar" : "Mostrar")),
              
             SizedBox(height: 20),
              if(mostrarTexto)
               Text(
                  "Flutter es un framework desarrollado por Google "
                  "que permite crear aplicaciones móviles, web y "
                  "de escritorio usando un solo código.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20,
                  ),
                ),
              
             
           
          ]
        ),
      ),
    );
  }
}

//EJERCICIO 5
class Formulario extends StatefulWidget {
  const Formulario({super.key});

  @override
  State<Formulario> createState() => _FormularioState();
}

class _FormularioState extends State<Formulario> {
  final TextEditingController nombreController = TextEditingController();
  String saludo = "Escribe tu nombre";

  final TextEditingController nombreController1 = TextEditingController();
  String saludo1 = "Escribe tu programa";

  final TextEditingController nombreController2 = TextEditingController();
  String saludo2 = "Escribe tu ciudad";


  void mostrarSaludo(){
    setState(() {
      saludo = "Hola, ${nombreController.text}. estudias ${nombreController1.text} y vives en ${nombreController2.text}";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("FORMULARIO"),
        backgroundColor: Colors.greenAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            TextField(
              controller: nombreController,
              decoration: InputDecoration(
                labelText: "Nombre",
                
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10,),
            TextField(
              controller: nombreController1,
              decoration: InputDecoration(
                labelText: "Programa",
                
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10,),
            TextField(
              controller: nombreController2,
              decoration: InputDecoration(
                labelText: "Ciudad",
                
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 20,),
            ElevatedButton(
              onPressed: mostrarSaludo, 
              child: Text("Mostrar información")),

            SizedBox(height: 20,),
            Text(saludo, style: TextStyle(color: Colors.greenAccent, 
            fontSize: 24, fontWeight: FontWeight.bold),),
          ],
        ),
      ),
    );
  }
}

//EJERCICO 6
class ConfirmarAsistencia extends StatefulWidget {
  const ConfirmarAsistencia({super.key});

  @override
  State<ConfirmarAsistencia> createState() => _ConfirmarAsistenciaState();
}

class _ConfirmarAsistenciaState extends State<ConfirmarAsistencia> {
  bool asistencia = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: const Text("Confirmar asistencia"),
        backgroundColor: Colors.pink,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            CheckboxListTile(
              title: const Text("Confirmar asistencia"),
              value: asistencia,

              onChanged: (value) {

                setState(() {
                  asistencia = value!;
                });

              },
            ),

            const SizedBox(height: 30),

            Text(
              asistencia
                  ? "Asistencia confirmada"
                  : "Asistencia pendiente",

              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}