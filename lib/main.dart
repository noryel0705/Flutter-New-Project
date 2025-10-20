import 'package:flutter/material.dart';

void main() {
  runApp(const PythonTutorialApp());
}

class PythonTutorialApp extends StatelessWidget {
  const PythonTutorialApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Python Learning Hub',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.greenAccent),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _title = 'Python Learning Hub';
  Widget _content = const WelcomePage();

  void _selectTopic(String title, Widget page) {
    setState(() {
      _title = title;
      _content = page;
    });
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_title),
        centerTitle: true,
        elevation: 8,
        backgroundColor: Colors.green.shade600,
        foregroundColor: Colors.white,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: Icon(Icons.menu_book_rounded, color: Colors.white),
          ),
        ],
      ),
      drawer: Drawer(
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.green.shade100, Colors.green.shade50],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: ListView(
            children: [
              DrawerHeader(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.green.shade800, Colors.greenAccent],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: const Center(
                  child: Text(
                    '🐍 Python Topics',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
              ),
              _drawerItem('Introduction', const PythonIntroPage()),
              _drawerItem('Data Types', const PythonDataTypesPage()),
              _drawerItem('Operators', const PythonOperatorsPage()),
              _drawerItem('Casting', const PythonCastingPage()),
              _drawerItem('Arrays', const PythonArraysPage()),
              _drawerItem('For Loops', const PythonForLoopsPage()),
              _drawerItem('Range', const PythonRangePage()),
              _drawerItem('Comments', const PythonCommentsPage()),
              _drawerItem('Output', const PythonOutputPage()),
              _drawerItem('Syntax', const PythonSyntaxPage()),
              _drawerItem('Numbers', const PythonNumbersPage()),
              _drawerItem('Sets', const PythonSetsPage()),
              _drawerItem('Dictionaries', const PythonDictionariesPage()),
              _drawerItem('OOP', const PythonOOPPage()),
              _drawerItem('Iterators', const PythonIteratorsPage()),
              _drawerItem('User Input', const PythonUserInputPage()),
            ],
          ),
        ),
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 500),
        transitionBuilder: (child, animation) {
          return FadeTransition(opacity: animation, child: child);
        },
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.white, Colors.green.shade50],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: _content,
        ),
      ),
      bottomNavigationBar: Container(
        color: Colors.green.shade700,
        padding: const EdgeInsets.all(12),
        child: const Text(
          '📖 Keep learning — small progress each day adds up to big results!',
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white70, fontSize: 14),
        ),
      ),
    );
  }

  Widget _drawerItem(String title, Widget page) {
    return ListTile(
      leading: const Icon(Icons.code_rounded, color: Colors.green),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      onTap: () => _selectTopic(title, page),
    );
  }
}

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          const SizedBox(height: 20),
          Image.network(
            'https://upload.wikimedia.org/wikipedia/commons/c/c3/Python-logo-notext.svg',
            height: 120,
          ),
          const SizedBox(height: 20),
          const Text(
            'Welcome to Python Learning Hub 🐍',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'A complete beginner-friendly journey through Python — from basics to OOP. Each topic includes explanations, examples, and small challenges to test what you’ve learned.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, height: 1.6),
          ),
          const SizedBox(height: 40),
          const Divider(thickness: 1.5),
          const Text(
            'Start by opening the 📘 drawer and choosing your first topic!',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 50),
        ],
      ),
    );
  }
}

class TopicPage extends StatelessWidget {
  final String title;
  final String description;
  final String example;
  final String extraContent;

  const TopicPage({
    super.key,
    required this.title,
    required this.description,
    required this.example,
    required this.extraContent,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Card(
        elevation: 6,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.green)),
              const SizedBox(height: 16),
              Text(description,
                  style: const TextStyle(fontSize: 17, height: 1.6)),
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(example,
                    style: const TextStyle(
                        color: Colors.greenAccent,
                        fontFamily: 'Courier',
                        fontSize: 16)),
              ),
              const SizedBox(height: 16),
              Text(extraContent,
                  style: const TextStyle(fontSize: 16, height: 1.6)),
            ],
          ),
        ),
      ),
    );
  }
}

/// --- PRESERVED: PythonIntroPage and PythonDataTypesPage (unchanged) ---

class PythonIntroPage extends StatelessWidget {
  const PythonIntroPage({super.key});
  @override
  Widget build(BuildContext context) {
    return const TopicPage(
      title: 'Python Introduction',
      description:
      'Python is a popular, easy-to-learn programming language used in web development, data science, AI, and automation.'
          'Python is a high-level, interpreted, and general-purpose programming language created by Guido van Rossum and first released in 1991. It is widely recognized for its simplicity, readability, and elegant syntax, which allows programmers to express concepts in fewer'
          'lines of code compared to other languages like C++ or Java. Python supports multiple programming paradigms, including object-oriented, procedural, and functional programming, making it highly versatile for various applications. Its extensive standard'
          'library and vast ecosystem of third-party packages enable developers to perform tasks ranging from web development, data analysis, artificial intelligence, and machine learning, to automation, scripting, and scientific computing. Python is an interpreted'
          'language, meaning code is executed line by line without requiring compilation, which enhances debugging and portability. It is also cross-platform, running seamlessly on Windows, macOS, and Linux. Python’s strong community support, combined with'
          'frameworks like Django, Flask, TensorFlow, and NumPy, has made it one of the most in-demand programming languages worldwide. Its philosophy, summarized in the Zen of Python, emphasizes clarity, simplicity, and practicality—making Python both beginner-friendly and powerful enough for professional software development.',
      example: 'print("Hello, Python!")',
      extraContent:
      'Python emphasizes readability with its simple syntax. It uses indentation instead of braces, making code easy to understand.',
    );
  }
}

class PythonDataTypesPage extends StatelessWidget {
  const PythonDataTypesPage({super.key});
  @override
  Widget build(BuildContext context) {
    return const TopicPage(
      title: 'Python Data Types',
      description:
      'Data types classify data into categories such as integers, floats, strings, and booleans.'
          'In Python, data types represent the classification of values that determine what kind of operations can be performed on them. Every variable in Python holds a specific data type, and the interpreter automatically assigns it when a value is created — a concept known as'
          'dynamic typing. The most commonly used built-in data types include integers (int), which store whole numbers like 10 or -5; floating-point numbers (float), which represent decimal values such as 3.14 or -0.001; and complex numbers (complex),'
          'used in advanced mathematical computations involving real and imaginary parts (e.g., 2 + 3j). For text data, Python uses strings (str), enclosed in single or double quotes, like "Hello" or "Python". It also supports Boolean (bool) values—True and False—commonly used in logical operations and conditions.',
      example:
      'x = 10\npi = 3.14\nname = "Alice"\nis_valid = True\nprint(type(x), type(name))',
      extraContent:
      'Python supports several data types: int, float, str, bool, list, tuple, set, and dict.'
          'For storing collections of data, Python provides powerful sequence and mapping types:'
          'Lists (list) are ordered, mutable collections that can hold different types of elements ([1, "apple", 3.5]).'
          'Tuples (tuple) are similar to lists but immutable, meaning their elements cannot be changed after creation ((1, 2, 3)).'
          'Sets (set) are unordered collections of unique elements, ideal for removing duplicates ({"apple", "banana", "cherry"}).'
          'Dictionaries (dict) store data in key–value pairs, making them efficient for lookups ({"name": "Alice", "age": 25}).'
          'Python also supports type conversion, allowing developers to change between types using built-in functions like int(), float(), str(), and bool(). Understanding data types is essential because they form the foundation of how Python programs store, process, and manipulate information efficiently.',
    );
  }
}

/// --- UPDATED: All other TopicPages with formal academic detail ---

class PythonOperatorsPage extends StatelessWidget {
  const PythonOperatorsPage({super.key});
  @override
  Widget build(BuildContext context) {
    return const TopicPage(
      title: 'Python Operators',
      description:
      'In Python, operators are syntactic constructs that denote computations, comparisons, and manipulations of operands. '
          'Operators are categorized according to the semantics they embody: arithmetic operators implement fundamental arithmetic operations (addition, subtraction, multiplication, division, modulus, exponentiation, and floor division); comparison operators evaluate relational predicates and yield Boolean outcomes; logical operators compose Boolean expressions (conjunction, disjunction, negation); bitwise operators perform operations at the binary digit level for integer operands; assignment operators mutate variable bindings, and membership and identity operators enable queries on collections and object identity respectively. The behavior of many operators can be customized for user defined types via special method overloading (for example, __add__, __eq__, and __contains__).',
      example:
      'a = 12\nb = 5\n# Arithmetic\nsum_ = a + b\npower = a ** b\n# Comparison\nis_greater = a > b\n# Logical\ncond = (a > 0) and (b < 10)\nprint(sum_, power, is_greater, cond)',
      extraContent:
      'Key considerations:\n\n'
          '• Operator precedence governs the order of evaluation; use parentheses to enforce explicit grouping.\n'
          '• Comparison operators return instances of bool (True/False) and are frequently used in control flow constructs.\n'
          '• Operator overloading permits classes to define bespoke semantics for operators, thereby enabling idiomatic numerical and domain-specific abstractions.\n'
          '• Bitwise operators operate on integer representations at the bit level and are useful in low-level programming and performance-sensitive code.',
    );
  }
}

class PythonCastingPage extends StatelessWidget {
  const PythonCastingPage({super.key});
  @override
  Widget build(BuildContext context) {
    return const TopicPage(
      title: 'Python Casting (Type Conversion)',
      description:
      'Type conversion, commonly referred to as casting, is the explicit or implicit transformation of a value from one data type to another. Python effectuates implicit conversions in situations where a lossless promotion is safe (for instance, promotion of an int to a float during arithmetic). Explicit conversion is facilitated by constructor-like functions such as int(), float(), str(), bool(), list(), tuple(), set(), and dict(). Casting is essential when interfacing heterogeneous data sources, parsing textual input, or performing operations that require homogenous operand types. Incorrect or unsafe casting may yield exceptions (e.g., ValueError) or unintended truncation and semantic loss.',
      example:
      's = "42"\nnum = int(s)        # explicit cast from str to int\nf = float(num)        # int to float (implicit safe promotion also supported)\narr = [1, 2, 3]\nset_copy = set(arr)   # list to set conversion\nprint(num, f, set_copy)',
      extraContent:
      'Practical notes:\n\n'
          '• Use try/except to guard casts where input may be malformed.\n'
          '• Converting floating-point numbers to integers truncates toward zero, potentially losing fractional information.\n'
          '• Certain conversions are not invertible (for example, str(3.14159) → "3.14159" may lose numeric precision semantics when parsed back).\n'
          '• The typing module and explicit validation libraries (e.g., pydantic) are recommended for robust runtime type enforcement in larger codebases.',
    );
  }
}

class PythonArraysPage extends StatelessWidget {
  const PythonArraysPage({super.key});
  @override
  Widget build(BuildContext context) {
    return const TopicPage(
      title: 'Python Arrays (Lists)',
      description:
      'Python provides list as the primary built-in sequence type serving the role of a dynamic array. A list is an ordered, heterogeneous, and mutable container that supports positional indexing, slicing, and a comprehensive set of mutation and query operations. Lists are implemented as array-backed sequences in CPython, affording amortized O(1) append semantics and efficient indexed access; however, certain operations (e.g., insertions near the front) have linear complexity. For numerical and matrix computations requiring contiguous typed storage and vectorized operations, external libraries such as NumPy provide ndarray which offers superior memory density and performance characteristics.',
      example:
      'fruits = ["apple", "banana", "cherry"]\nfruits.append("date")\nprint(fruits[0])        # "apple"\nsub = fruits[1:3]      # slicing returns a new list\nfruits[0] = "apricot"  # mutation\nprint(fruits)',
      extraContent:
      'Analytical remarks:\n\n'
          '• Use list comprehensions for concise construction and transformation of sequences.\n'
          '• Consider tuple for fixed-size, immutable collections to signal intent and enable certain optimizations.\n'
          '• For large-scale numeric datasets, prefer NumPy arrays to leverage vectorized operations and lower memory overhead.\n'
          '• Common list methods include append, extend, insert, remove, pop, clear, index, count, sort, and reverse.',
    );
  }
}

class PythonForLoopsPage extends StatelessWidget {
  const PythonForLoopsPage({super.key});
  @override
  Widget build(BuildContext context) {
    return const TopicPage(
      title: 'Python For Loops',
      description:
      'The for loop in Python is an iteration construct that traverses iterable objects (such as sequences, generators, or other objects implementing the iterable protocol) yielding successive elements. Unlike classical C-style for loops predicated on index arithmetic, Python’s for construct directly binds each element of the iterable to a loop variable, thereby promoting idiomatic and readable iteration. The for loop is frequently used with range(), enumerate(), zip(), and comprehension constructs to effect sequence traversal, index-aware iteration, and parallel iteration respectively.',
      example:
      'words = ["analysis", "model", "result"]\nfor idx, word in enumerate(words, start=1):\n    print(idx, word)\n\n# Using range\nfor i in range(0, 10, 2):\n    print(i)',
      extraContent:
      'Technical observations:\n\n'
          '• The iterable protocol requires __iter__() to return an iterator and __next__() to produce successive elements.\n'
          '• Use enumerate() when indices are required to avoid manual index management.\n'
          '• Loop control statements—break, continue, and else—provide additional flow control semantics; for ... else executes the else block when the loop is not terminated by break.\n'
          '• For performance-sensitive loops over large numeric datasets, consider vectorized operations (NumPy) or compiled extensions to mitigate Python-level loop overhead.',
    );
  }
}

class PythonRangePage extends StatelessWidget {
  const PythonRangePage({super.key});
  @override
  Widget build(BuildContext context) {
    return const TopicPage(
      title: 'Python Range()',
      description:
      'The range() function is a built-in utility that produces an immutable sequence of integers defined by start, stop, and step parameters. It is commonly used to generate index sequences for iteration without allocating a list of integers in memory, as range yields a memory-efficient range object that implements the sequence protocol. The semantics of range support both single-argument (stop), two-argument (start, stop), and three-argument (start, stop, step) forms; the generated values follow half-open interval convention [start, stop).',
      example:
      'for i in range(5):\n    print(i)      # 0,1,2,3,4\n\nfor i in range(2, 10, 3):\n    print(i)      # 2,5,8',
      extraContent:
      'Important remarks:\n\n'
          '• range objects are iterable and support membership tests, indexing, slicing, and length queries without materializing the entire integer sequence.\n'
          '• Negative step values enable reverse sequences; range(5, 0, -1) produces 5,4,3,2,1.\n'
          '• For very large numerical sequences, range remains memory efficient compared to list(range(...)).',
    );
  }
}

class PythonCommentsPage extends StatelessWidget {
  const PythonCommentsPage({super.key});
  @override
  Widget build(BuildContext context) {
    return const TopicPage(
      title: 'Python Comments',
      description:
      'Comments are lexical constructs that are ignored by the Python interpreter and exist solely to convey intent, rationale, and documentation to human readers. In Python, single-line comments commence with the hash character (#) and extend to the end of the line. Multi-line commentary is commonly represented with contiguous single-line comments or with triple-quoted string literals when used as module, class, or function docstrings; the latter are accessible via the __doc__ attribute and should be used for formal program documentation rather than arbitrary commentary.',
      example:
      '# This is a single-line comment\nprint("Hello")  # Inline comment\n\n"""Module docstring: This module demonstrates examples."""',
      extraContent:
      'Documentation guidance:\n\n'
          '• Use docstrings (triple-quoted strings) to document the purpose, parameters, and return semantics of modules, classes, and functions; such docstrings are accessible to tools and IDEs.\n'
          '• Favor concise, meaningful comments that explain why code exists, not merely restating what it does.\n'
          '• Adopt a consistent commenting and documentation style (e.g., NumPy, Google, or reStructuredText formats) for project-wide coherence.',
    );
  }
}

class PythonOutputPage extends StatelessWidget {
  const PythonOutputPage({super.key});
  @override
  Widget build(BuildContext context) {
    return const TopicPage(
      title: 'Python Output (Printing and Formatting)',
      description:
      'Output in Python is commonly produced using the print() function for writing textual representations of objects to the standard output stream. Print accepts multiple arguments, an optional separator, an end terminator, and a file parameter to redirect output. For programmatic or user-facing output, formatted strings (f-strings), str.format(), and legacy %-formatting provide mechanisms for interpolating and formatting values with control over numeric precision, alignment, and representation.',
      example:
      'value = 3.14159\nprint("Value:", value)\nprint(f"Formatted: {value:.2f}")  # formatted to 2 decimal places',
      extraContent:
      'Best practices:\n\n'
          '• Use f-strings (available from Python 3.6) for readable and efficient string interpolation in most cases.\n'
          '• For structured logging in production systems, prefer the logging module to control verbosity, handlers, and destinations rather than using print().\n'
          '• When printing large data structures, consider pretty-printing (pprint) or serialization for improved readability.',
    );
  }
}

class PythonSyntaxPage extends StatelessWidget {
  const PythonSyntaxPage({super.key});
  @override
  Widget build(BuildContext context) {
    return const TopicPage(
      title: 'Python Syntax',
      description:
      'Python syntax forms the lexical and grammatical rules that govern how programs are written and interpreted. Key syntactic features include the use of indentation to delimit blocks, the expression-oriented nature of the language, and significant whitespace which promotes readability. Python’s syntax favors concise constructs (e.g., list comprehensions, context managers with the with statement) and eschews extraneous punctuation, thereby encouraging a uniform coding style articulated in the PEP 8 style guide and the Zen of Python aphorisms.',
      example:
      'if x > 0:\n    print("positive")\n\nwith open("file.txt") as f:\n    data = f.read()',
      extraContent:
      'Syntactic considerations:\n\n'
          '• Consistent indentation (preferably 4 spaces) is essential; mixing tabs and spaces can raise IndentationError.\n'
          '• Use context managers to ensure deterministic resource management (files, locks, network connections).\n'
          '• Comply with PEP 8 for improved readability and maintainability across collaborative codebases.',
    );
  }
}

class PythonNumbersPage extends StatelessWidget {
  const PythonNumbersPage({super.key});
  @override
  Widget build(BuildContext context) {
    return const TopicPage(
      title: 'Python Numbers',
      description:
      'Python’s numeric model comprises several built-in numeric types, principally int for arbitrary-precision integers, float for double-precision floating-point numbers (IEEE 754), and complex for complex-valued numbers with real and imaginary components. The int type permits integers of unbounded magnitude limited only by available memory, while float is suitable for approximated real arithmetic and scientific computation, subject to rounding and representation constraints. For domain-specific numeric processing, the decimal module affords decimal floating-point arithmetic with configurable precision, and third-party libraries (e.g., NumPy) provide array-oriented numeric types optimized for performance.',
      example:
      'i = 42\nf = 3.14159\nz = 1 + 2j\nprint(type(i), type(f), type(z))\n# Decimal example\nfrom decimal import Decimal\npi_dec = Decimal("3.14159")',
      extraContent:
      'Numerical remarks:\n\n'
          '• Floating-point arithmetic is subject to rounding error; avoid equality comparisons for floats without tolerance.\n'
          '• For financial and high-precision domains, prefer Decimal to mitigate binary floating-point artifacts.\n'
          '• Use math and statistics modules for common mathematical operations and probabilistic computations; leverage NumPy for vectorized numeric workloads.',
    );
  }
}

class PythonSetsPage extends StatelessWidget {
  const PythonSetsPage({super.key});
  @override
  Widget build(BuildContext context) {
    return const TopicPage(
      title: 'Python Sets',
      description:
      'A set in Python represents an unordered collection of unique, hashable elements and is implemented via a hash table. Sets enable efficient membership testing, deduplication, and classical set-theoretic operations such as union, intersection, difference, and symmetric difference. Because sets are unordered, they do not preserve element insertion order (although Python 3.7+ has deterministic iteration order for insertion, this should not be relied upon for ordering semantics). There also exists frozenset, an immutable variant suitable for use as keys in mappings or as elements of other sets.',
      example:
      'A = {1, 2, 3}\nB = {2, 3, 4}\nprint(A.union(B))          # {1,2,3,4}\nprint(A.intersection(B))   # {2,3}',
      extraContent:
      'Operational notes:\n\n'
          '• Elements must be hashable; mutable containers (like lists) cannot be elements of a set.\n'
          '• Set operations are typically O(1) for membership tests and O(n) for aggregate operations, depending on operand sizes.\n'
          '• Use sets to remove duplicates from sequences or to perform efficient membership and relational queries.',
    );
  }
}

class PythonDictionariesPage extends StatelessWidget {
  const PythonDictionariesPage({super.key});
  @override
  Widget build(BuildContext context) {
    return const TopicPage(
      title: 'Python Dictionaries',
      description:
      'Dictionaries are associative, mutable mappings from keys to values and constitute one of Python’s most fundamental composite data structures. Keys must be hashable and unique within a dictionary; values can be of any type. Dictionaries provide amortized constant-time access, insertion, and deletion for typical workloads and are implemented using a hash table in CPython. They are the canonical structure for representing structured records, configurations, and JSON-like data in Python programs.',
      example:
      'person = {"name": "Alice", "age": 25}\nprint(person["name"])\nperson["email"] = "alice@example.com"\n# Iterating\nfor key, value in person.items():\n    print(key, value)',
      extraContent:
      'Design notes:\n\n'
          '• Use dict.get(key, default) to obtain values safely without raising KeyError.\n'
          '• For order-sensitive mappings, the built-in dict maintains insertion order (Python 3.7+), and collections.OrderedDict may be used where explicit historical semantics are required.\n'
          '• For large-scale keyed datasets, consider specialized mapping types or external datastores depending on persistence and concurrency requirements.',
    );
  }
}

class PythonOOPPage extends StatelessWidget {
  const PythonOOPPage({super.key});
  @override
  Widget build(BuildContext context) {
    return const TopicPage(
      title: 'Python Object-Oriented Programming (OOP)',
      description:
      'Python supports object-oriented programming, enabling developers to model domains using classes, encapsulation, inheritance, and polymorphism. A class is a lexical blueprint that defines attributes (data) and methods (behavior), and object instances realize that blueprint with concrete state. Python’s model for OOP is pragmatic—supporting multiple inheritance, dynamic attribute addition, and duck typing—allowing flexible abstraction while encouraging explicit interfaces via protocols and abstract base classes (ABCs) where stronger contractual semantics are desired.',
      example:
      'class Person:\n    def __init__(self, name, age):\n        self.name = name\n        self.age = age\n    def greet(self):\n        return f"Hello, I am {self.name}"\n\np = Person("Alice", 30)\nprint(p.greet())',
      extraContent:
      'Architectural considerations:\n\n'
          '• Use composition to favor modularity and reusability when inheritance complicates design.\n'
          '• Leverage dataclasses (from Python 3.7) for concise value-object definitions with auto-generated methods.\n'
          '• For large systems, define explicit interfaces using ABCs and document side effects and invariants to improve maintainability.',
    );
  }
}

class PythonIteratorsPage extends StatelessWidget {
  const PythonIteratorsPage({super.key});
  @override
  Widget build(BuildContext context) {
    return const TopicPage(
      title: 'Python Iterators and Iterables',
      description:
      'Iterables and iterators form a core abstraction in Python for sequential access to elements. An iterable is any object that can produce an iterator via its __iter__ method; an iterator is an object with a __next__ method that yields the next element or raises StopIteration to signal termination. This protocol underpins generator functions, comprehensions, and many built-in constructs, enabling lazy evaluation and efficient pipeline processing of potentially large or infinite sequences.',
      example:
      'mylist = [10, 20, 30]\nit = iter(mylist)\nprint(next(it))  # 10\n\n# Generator example\ndef count(n):\n    i = 0\n    while i < n:\n        yield i\n        i += 1',
      extraContent:
      'Practical guidance:\n\n'
          '• Use generators to produce lazily-evaluated sequences without materializing the entire dataset in memory.\n'
          '• itertools provides a rich suite of iterator building blocks for combinatorics, accumulation, and filtering.\n'
          '• Always handle StopIteration appropriately when manually advancing iterators; prefer for loops for idiomatic iteration.',
    );
  }
}

class PythonUserInputPage extends StatelessWidget {
  const PythonUserInputPage({super.key});
  @override
  Widget build(BuildContext context) {
    return const TopicPage(
      title: 'Python User Input and I/O',
      description:
      'User input and input/output (I/O) operations allow programs to interact with external agents—users, files, networks, and other processes. The built-in input() function reads a line from standard input and returns it as a string; type conversion is typically required to transform this textual input into numeric or structured types. File I/O is facilitated via the open() function and context managers (with statement) to ensure deterministic resource release. For robust applications, consider higher-level libraries and structured parsing to validate and sanitize external inputs.',
      example:
      'name = input("Enter your name: ")\nage_str = input("Enter age: ")\ntry:\n    age = int(age_str)\nexcept ValueError:\n    print("Invalid age provided.")\n\n# File I/O\nwith open("data.txt", "r") as f:\n    contents = f.read()',
      extraContent:
      'Operational best practices:\n\n'
          '• Validate and sanitize all external input to prevent runtime errors and security vulnerabilities.\n'
          '• Use context managers (with) for file operations to guarantee closure and avoid resource leaks.\n'
          '• For complex input formats, prefer parsers (json, csv, argparse for CLI) and declarative validators to improve reliability.',
    );
  }
}
