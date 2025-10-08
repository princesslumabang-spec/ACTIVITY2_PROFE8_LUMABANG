import 'package:flutter/material.dart';

class LayoutExamplesView extends StatelessWidget {
  const LayoutExamplesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter Layout Examples')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          _Section(title: '1) Row with three Texts, equal spacing', child: _Example1()),
          _Section(title: '2) Column with two buttons centered', child: _Example2()),
          _Section(title: '3) Container with padding, margin, bg color', child: _Example3()),
          _Section(title: '4) Profile card: Row + Column', child: _Example4()),
          _Section(title: '5) Responsive Row using Expanded', child: _Example5()),
          _Section(title: '6) Navigation bar Row with evenly spaced icons', child: _Example6()),
          _Section(title: '7) Stack with background image + FAB overlay', child: _Example7()),
          _Section(title: '8) Flexible in Column for orientation changes', child: _Example8()),
          _Section(title: '9) Chat bubble UI', child: _Example9()),
          _Section(title: '10) Grid-like layout using Row + Column (no GridView)', child: _Example10()),
        ],
      ),
    );
  }
}

// Reusable list-only widget for embedding on other pages (e.g., Home)
class LayoutExamplesList extends StatelessWidget {
  const LayoutExamplesList({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        _Section(title: '1) Row with three Texts, equal spacing', child: _Example1()),
        _Section(title: '2) Column with two buttons centered', child: _Example2()),
        _Section(title: '3) Container with padding, margin, bg color', child: _Example3()),
        _Section(title: '4) Profile card: Row + Column', child: _Example4()),
        _Section(title: '5) Responsive Row using Expanded', child: _Example5()),
        _Section(title: '6) Navigation bar Row with evenly spaced icons', child: _Example6()),
        _Section(title: '7) Stack with background image + FAB overlay', child: _Example7()),
        _Section(title: '8) Flexible in Column for orientation changes', child: _Example8()),
        _Section(title: '9) Chat bubble UI', child: _Example9()),
        _Section(title: '10) Grid-like layout using Row + Column (no GridView)', child: _Example10()),
      ],
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final Widget child;
  const _Section({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            child,
          ],
        ),
      ),
    );
  }
}

class _Example1 extends StatelessWidget {
  const _Example1();
  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Text('One'),
        Text('Two'),
        Text('Three'),
      ],
    );
  }
}

class _Example2 extends StatelessWidget {
  const _Example2();
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 140,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ElevatedButton(onPressed: () {}, child: const Text('Button A')),
            const SizedBox(height: 12),
            OutlinedButton(onPressed: () {}, child: const Text('Button B')),
          ],
        ),
      ),
    );
  }
}

class _Example3 extends StatelessWidget {
  const _Example3();
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.teal.shade50,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Text('This text is inside a decorated Container'),
    );
  }
}

class _Example4 extends StatelessWidget {
  const _Example4();
  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        CircleAvatar(radius: 28, backgroundColor: Colors.blue, child: Icon(Icons.person, color: Colors.white)),
        SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Jane Doe', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
              SizedBox(height: 4),
              Text('Flutter Developer'),
              SizedBox(height: 2),
              Text('jane.doe@example.com', style: TextStyle(color: Colors.grey)),
            ],
          ),
        ),
      ],
    );
  }
}

class _Example5 extends StatelessWidget {
  const _Example5();
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 60,
            color: Colors.indigo.shade100,
            alignment: Alignment.center,
            child: const Text('Left 50%'),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Container(
            height: 60,
            color: Colors.indigo.shade200,
            alignment: Alignment.center,
            child: const Text('Right 50%'),
          ),
        ),
      ],
    );
  }
}

class _Example6 extends StatelessWidget {
  const _Example6();
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Icon(Icons.home),
          Icon(Icons.search),
          Icon(Icons.favorite_border),
          Icon(Icons.person_outline),
        ],
      ),
    );
  }
}

class _Example7 extends StatelessWidget {
  const _Example7();
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 160,
      child: Stack(
        children: [
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage('https://images.unsplash.com/photo-1504384308090-c894fdcc538d?w=1200&q=60'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          Positioned(
            right: 12,
            bottom: 12,
            child: FloatingActionButton(
              onPressed: () {},
              mini: true,
              child: const Icon(Icons.add),
            ),
          ),
        ],
      ),
    );
  }
}

class _Example8 extends StatelessWidget {
  const _Example8();
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 140,
      child: Column(
        children: [
          Flexible(
            flex: 2,
            child: Container(
              color: Colors.orange.shade200,
              alignment: Alignment.center,
              child: const Text('Flexible 2'),
            ),
          ),
          const SizedBox(height: 8),
          Flexible(
            flex: 1,
            child: Container(
              color: Colors.orange.shade100,
              alignment: Alignment.center,
              child: const Text('Flexible 1'),
            ),
          ),
        ],
      ),
    );
  }
}

class _Example9 extends StatelessWidget {
  const _Example9();
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.lightBlue.shade50,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
            bottomRight: Radius.circular(16),
          ),
          border: Border.all(color: Colors.lightBlue.shade200),
        ),
        child: const Text('Hello! This is a chat bubble.'),
      ),
    );
  }
}

class _Example10 extends StatelessWidget {
  const _Example10();
  @override
  Widget build(BuildContext context) {
    // 2x3 grid-like layout using Rows and Columns
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: _gridTile('A')),
            const SizedBox(width: 8),
            Expanded(child: _gridTile('B')),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(child: _gridTile('C')),
            const SizedBox(width: 8),
            Expanded(child: _gridTile('D')),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(child: _gridTile('E')),
            const SizedBox(width: 8),
            Expanded(child: _gridTile('F')),
          ],
        ),
      ],
    );
  }

  Widget _gridTile(String label) {
    return Container(
      height: 70,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.green.shade100,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
    );
  }
}


