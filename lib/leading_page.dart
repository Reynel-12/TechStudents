import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _serviciosKey = GlobalKey();
  final GlobalKey _nosotrosKey = GlobalKey();
  final GlobalKey _contactoKey = GlobalKey();

  final TextEditingController _nombreController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _asuntoController = TextEditingController();
  final TextEditingController _mensajeController = TextEditingController();

  void _scrollToSection(GlobalKey key) {
    final context = key.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          children: [
            _buildHeader(),
            _buildHeroSection(),
            _buildServicesSection(),
            _buildAboutSection(),
            _buildTestimonialsSection(),
            _buildContactSection(),
            _buildFooter(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      height: 56,
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey, width: 0.5)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            Row(
              children: [
                Icon(Icons.code, color: Colors.blue[600], size: 24),
                const SizedBox(width: 8),
                const Text(
                  'TechStudents',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const Spacer(),
            _buildResponsiveNavigation(),
          ],
        ),
      ),
    );
  }

  Widget _buildResponsiveNavigation() {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (MediaQuery.of(context).size.width > 600) {
          return Row(
            children: [
              _buildNavLink('Servicios', () => _scrollToSection(_serviciosKey)),
              const SizedBox(width: 24),
              _buildNavLink('Nosotros', () => _scrollToSection(_nosotrosKey)),
              const SizedBox(width: 24),
              _buildNavLink('Contacto', () => _scrollToSection(_contactoKey)),
            ],
          );
        } else {
          return PopupMenuButton<String>(
            icon: const Icon(Icons.menu),
            onSelected: (value) {
              switch (value) {
                case 'servicios':
                  _scrollToSection(_serviciosKey);
                  break;
                case 'nosotros':
                  _scrollToSection(_nosotrosKey);
                  break;
                case 'contacto':
                  _scrollToSection(_contactoKey);
                  break;
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(value: 'servicios', child: Text('Servicios')),
              const PopupMenuItem(value: 'nosotros', child: Text('Nosotros')),
              const PopupMenuItem(value: 'contacto', child: Text('Contacto')),
            ],
          );
        }
      },
    );
  }

  Widget _buildNavLink(String text, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          decoration: TextDecoration.underline,
          decorationStyle: TextDecorationStyle.solid,
        ),
      ),
    );
  }

  Widget _buildHeroSection() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [Colors.blue[50]!, Colors.indigo[100]!],
        ),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: MediaQuery.of(context).size.height * 0.1,
          horizontal: 16,
        ),
        child: Column(
          children: [
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 800),
              child: Column(
                children: [
                  Text(
                    'Servicios Tecnológicos para Estudiantes',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: _getResponsiveFontSize(context, 32, 48),
                      fontWeight: FontWeight.bold,
                      height: 1.1,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Somos dos estudiantes de Ingeniería Informática apasionados por la tecnología. Ofrecemos soluciones digitales de calidad para ayudar a otros estudiantes en sus proyectos académicos.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: _getResponsiveFontSize(context, 16, 20),
                      color: Colors.grey[600],
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 32),
                  _buildHeroButtons(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroButtons() {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth > 400) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () => _scrollToSection(_contactoKey),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue[600],
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 16,
                  ),
                ),
                child: const Text('Solicitar Servicio'),
              ),
              const SizedBox(width: 16),
              OutlinedButton(
                onPressed: () => _scrollToSection(_serviciosKey),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 16,
                  ),
                ),
                child: const Text('Ver Servicios'),
              ),
            ],
          );
        } else {
          return Column(
            children: [
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => _scrollToSection(_contactoKey),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue[600],
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text('Solicitar Servicio'),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => _scrollToSection(_serviciosKey),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text('Ver Servicios'),
                ),
              ),
            ],
          );
        }
      },
    );
  }

  Widget _buildServicesSection() {
    return Container(
      key: _serviciosKey,
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        vertical: MediaQuery.of(context).size.height * 0.08,
        horizontal: 16,
      ),
      child: Column(
        children: [
          Text(
            'Nuestros Servicios',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: _getResponsiveFontSize(context, 28, 40),
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Ofrecemos una amplia gama de servicios tecnológicos adaptados a las necesidades de estudiantes',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: _getResponsiveFontSize(context, 16, 20),
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 48),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: _buildServicesGrid(),
          ),
        ],
      ),
    );
  }

  Widget _buildServicesGrid() {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Máximo ancho por tarjeta, ajusta este valor a tu gusto
        const double maxCardWidth = 400;

        // Calculamos columnas según el ancho disponible
        int crossAxisCount = (constraints.maxWidth / maxCardWidth).floor();
        if (crossAxisCount < 1) {
          crossAxisCount = 1;
        } else {
          crossAxisCount = 2;
        }

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 24,
            mainAxisSpacing: 24,
            // Ajusta la proporción dinámicamente para evitar espacio sobrante
            childAspectRatio:
                constraints.maxWidth / crossAxisCount / (maxCardWidth * 0.75),
          ),
          itemCount: 4,
          itemBuilder: (context, index) {
            final services = [
              _buildServiceCard(
                Icons.laptop,
                'Desarrollo Web',
                'Creamos sitios web modernos y responsivos para proyectos académicos y personales',
                [
                  'Páginas web estáticas y dinámicas',
                  'Aplicaciones web interactivas',
                  'Diseño responsive',
                ],
              ),
              _buildServiceCard(
                Icons.code,
                'Programación y Software',
                'Desarrollo de aplicaciones y scripts para automatizar tareas y resolver problemas',
                [
                  'Aplicaciones de escritorio',
                  'Scripts de automatización',
                  'Bases de datos',
                ],
              ),
              _buildServiceCard(
                Icons.book,
                'Asesoría Académica',
                'Apoyo en proyectos universitarios y resolución de dudas técnicas',
                [
                  'Revisión de código',
                  'Explicación de conceptos',
                  'Apoyo en proyectos finales',
                ],
              ),
              _buildServiceCard(
                Icons.people,
                'Soporte Técnico',
                'Ayuda con instalación de software, configuración de entornos y resolución de problemas',
                [
                  'Configuración de entornos de desarrollo',
                  'Instalación de software',
                  'Resolución de errores',
                ],
              ),
            ];
            return services[index];
          },
        );
      },
    );
  }

  Widget _buildServiceCard(
    IconData icon,
    String title,
    String description,
    List<String> features,
  ) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 32, color: Colors.blue[600]),
            const SizedBox(height: 16),
            Text(
              title,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(description, style: TextStyle(color: Colors.grey[600])),
            const SizedBox(height: 16),
            ...features.map(
              (feature) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: [
                    Icon(
                      Icons.check_circle,
                      size: 16,
                      color: Colors.green[500],
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        feature,
                        style: const TextStyle(fontSize: 14),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAboutSection() {
    return Container(
      key: _nosotrosKey,
      width: double.infinity,
      color: Colors.grey[50],
      padding: EdgeInsets.symmetric(
        vertical: MediaQuery.of(context).size.height * 0.08,
        horizontal: 16,
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1200),
        child: LayoutBuilder(
          builder: (context, constraints) {
            if (constraints.maxWidth > 800) {
              return Row(
                children: [
                  Expanded(child: _buildAboutContent()),
                  const SizedBox(width: 48),
                  Expanded(child: _buildAboutImage()),
                ],
              );
            } else {
              return Column(
                children: [
                  _buildAboutContent(),
                  const SizedBox(height: 32),
                  _buildAboutImage(),
                ],
              );
            }
          },
        ),
      ),
    );
  }

  Widget _buildAboutContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Sobre Nosotros',
          style: TextStyle(
            fontSize: _getResponsiveFontSize(context, 28, 40),
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Somos dos estudiantes apasionados de Ingeniería Informática con experiencia práctica en desarrollo de software y tecnologías web. Combinamos conocimiento académico con habilidades técnicas para ofrecer soluciones de calidad.',
          style: TextStyle(
            fontSize: _getResponsiveFontSize(context, 16, 20),
            color: Colors.grey[600],
            height: 1.5,
          ),
        ),
        const SizedBox(height: 32),
        Row(
          children: [
            Expanded(child: _buildStatCard('50+', 'Proyectos Completados')),
            const SizedBox(width: 16),
            Expanded(child: _buildStatCard('30+', 'Estudiantes Ayudados')),
          ],
        ),
      ],
    );
  }

  Widget _buildStatCard(String number, String label) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 3,
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            number,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.blue[600],
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }

  Widget _buildAboutImage() {
    return Container(
      height: 300,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Colors.blue[400]!, Colors.purple[500]!],
        ),
      ),
      child: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.people, size: 64, color: Colors.white),
            SizedBox(height: 16),
            Text(
              'Equipo TechStudents',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Estudiantes de Ingeniería Informática',
              style: TextStyle(fontSize: 14, color: Colors.white70),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTestimonialsSection() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        vertical: MediaQuery.of(context).size.height * 0.08,
        horizontal: 16,
      ),
      child: Column(
        children: [
          Text(
            'Lo que dicen nuestros clientes',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: _getResponsiveFontSize(context, 28, 40),
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 48),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: _buildTestimonialsGrid(),
          ),
        ],
      ),
    );
  }

  Widget _buildTestimonialsGrid() {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Máximo ancho por tarjeta, ajusta este valor a tu gusto
        const double maxCardWidth = 400;

        // Calculamos columnas según el ancho disponible
        int crossAxisCount = (constraints.maxWidth / maxCardWidth).floor();
        if (crossAxisCount < 1) crossAxisCount = 1;
        return GridView.builder(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 24,
            mainAxisSpacing: 24,
            // Ajusta la proporción dinámicamente para evitar espacio sobrante
            childAspectRatio:
                constraints.maxWidth / crossAxisCount / (maxCardWidth * 0.75),
          ),
          itemCount: 3,
          itemBuilder: (context, index) {
            final services = [
              _buildTestimonialCard(
                'Me ayudaron con mi proyecto final de carrera. Su conocimiento y dedicación fueron excepcionales.',
                'María González',
                'Estudiante de Sistemas',
              ),
              _buildTestimonialCard(
                'Excelente servicio. Crearon mi página web exactamente como la imaginaba.',
                'Carlos Rodríguez',
                'Estudiante de Informática',
              ),
              _buildTestimonialCard(
                'Muy profesionales y comprensivos con las necesidades de estudiantes. Recomendados 100%.',
                'Ana Martínez',
                'Estudiante de Ingeniería',
              ),
            ];
            return services[index];
          },
        );
      },
    );
  }

  Widget _buildTestimonialCard(String testimonial, String name, String title) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: List.generate(
                5,
                (index) =>
                    Icon(Icons.star, size: 16, color: Colors.yellow[600]),
              ),
            ),
            const SizedBox(height: 16),
            Text(testimonial, style: TextStyle(color: Colors.grey[600])),
            const Spacer(),
            const SizedBox(height: 16),
            Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(
              title,
              style: TextStyle(fontSize: 12, color: Colors.grey[500]),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactSection() {
    return Container(
      key: _contactoKey,
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        vertical: MediaQuery.of(context).size.height * 0.08,
        horizontal: 16,
      ),
      child: Column(
        children: [
          Text(
            'Contáctanos',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: _getResponsiveFontSize(context, 28, 40),
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            '¿Tienes un proyecto en mente? Estamos aquí para ayudarte. Contáctanos y hablemos sobre cómo podemos colaborar.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: _getResponsiveFontSize(context, 16, 20),
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 48),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: _buildContactContent(),
          ),
        ],
      ),
    );
  }

  Widget _buildContactContent() {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth > 800) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: _buildContactForm()),
              const SizedBox(width: 48),
              Expanded(child: _buildContactInfo()),
            ],
          );
        } else {
          return Column(
            children: [
              _buildContactForm(),
              const SizedBox(height: 32),
              _buildContactInfo(),
            ],
          );
        }
      },
    );
  }

  Widget _buildContactForm() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          children: [
            LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth < 600) {
                  return Column(
                    children: [
                      TextFormField(
                        controller: _nombreController,
                        decoration: InputDecoration(
                          labelText: 'Nombre',
                          hintText: 'Tu nombre',
                          prefixIcon: const Icon(Icons.person_outline, color: Colors.blue),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.blue[600]!, width: 2),
                          ),
                          filled: true,
                          fillColor: Colors.grey[50],
                        ),
                      ),
                      const SizedBox(height: 20),
                      TextFormField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          labelText: 'Email',
                          hintText: 'tu@email.com',
                          prefixIcon: const Icon(Icons.email_outlined, color: Colors.blue),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.blue[600]!, width: 2),
                          ),
                          filled: true,
                          fillColor: Colors.grey[50],
                        ),
                      ),
                    ],
                  );
                } else {
                  return Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _nombreController,
                          decoration: InputDecoration(
                            labelText: 'Nombre',
                            hintText: 'Tu nombre',
                            prefixIcon: const Icon(Icons.person_outline, color: Colors.blue),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(color: Colors.blue[600]!, width: 2),
                            ),
                            filled: true,
                            fillColor: Colors.grey[50],
                          ),
                        ),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: TextFormField(
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          decoration: InputDecoration(
                            labelText: 'Email',
                            hintText: 'tu@email.com',
                            prefixIcon: const Icon(Icons.email_outlined, color: Colors.blue),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(color: Colors.blue[600]!, width: 2),
                            ),
                            filled: true,
                            fillColor: Colors.grey[50],
                          ),
                        ),
                      ),
                    ],
                  );
                }
              },
            ),
            const SizedBox(height: 20),
            TextFormField(
              controller: _asuntoController,
              decoration: InputDecoration(
                labelText: 'Asunto',
                hintText: '¿En qué podemos ayudarte?',
                prefixIcon: const Icon(Icons.subject_outlined, color: Colors.blue),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.blue[600]!, width: 2),
                ),
                filled: true,
                fillColor: Colors.grey[50],
              ),
            ),
            const SizedBox(height: 20),
            TextFormField(
              controller: _mensajeController,
              maxLines: 5,
              decoration: InputDecoration(
                labelText: 'Mensaje',
                hintText: 'Cuéntanos más detalles sobre tu proyecto...',
                prefixIcon: const Padding(
                  padding: EdgeInsets.only(bottom: 60),
                  child: Icon(Icons.message_outlined, color: Colors.blue),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.blue[600]!, width: 2),
                ),
                filled: true,
                fillColor: Colors.grey[50],
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 28),
            Container(
              width: double.infinity,
              height: 56,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.blue[600]!, Colors.blue[700]!],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.blue.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ElevatedButton(
                onPressed: _submitForm,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.send_outlined, color: Colors.white),
                    SizedBox(width: 8),
                    Text(
                      'Enviar Mensaje',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactInfo() {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Colors.white, Colors.blue.shade50],
            ),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 20,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: Column(
              children: [
                _buildContactInfoItem(
                  Icons.mail_outline,
                  'Email',
                  'contacto@techstudents.com',
                  Colors.blue.shade600,
                ),
                const SizedBox(height: 24),
                _buildContactInfoItem(
                  Icons.phone_outlined,
                  'Teléfono',
                  '+1 (555) 123-4567',
                  Colors.green.shade600,
                ),
                const SizedBox(height: 24),
                _buildContactInfoItem(
                  Icons.location_on_outlined,
                  'Ubicación',
                  'Universidad Local, Campus Principal',
                  Colors.orange.shade600,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Colors.indigo.shade50, Colors.purple.shade50],
            ),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 20,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.indigo.shade100,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        Icons.access_time,
                        color: Colors.indigo.shade600,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'Horarios de Atención',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                _buildScheduleItem('Lunes - Viernes', '9:00 AM - 6:00 PM', Icons.work_outline),
                const SizedBox(height: 12),
                _buildScheduleItem('Sábados', '10:00 AM - 2:00 PM', Icons.weekend_outlined),
                const SizedBox(height: 12),
                _buildScheduleItem('Domingos', 'Cerrado', Icons.block_outlined),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildContactInfoItem(IconData icon, String title, String info, Color iconColor) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: iconColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            size: 24,
            color: iconColor,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                info,
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 14,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildScheduleItem(String day, String hours, IconData icon) {
    return Row(
      children: [
        Icon(
          icon,
          size: 18,
          color: Colors.indigo.shade400,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                day,
                style: const TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                  color: Colors.black87,
                ),
              ),
              Text(
                hours,
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFooter() {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: Colors.grey, width: 0.5)),
      ),
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      child: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth > 600) {
            return Row(
              children: [
                Text(
                  '© 2024 TechStudents. Todos los derechos reservados.',
                  style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                ),
                const Spacer(),
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {},
                      child: Text(
                        'Términos de Servicio',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[500],
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                    const SizedBox(width: 24),
                    GestureDetector(
                      onTap: () {},
                      child: Text(
                        'Privacidad',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[500],
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            );
          } else {
            return Column(
              children: [
                Text(
                  '© 2024 TechStudents. Todos los derechos reservados.',
                  style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () {},
                      child: Text(
                        'Términos de Servicio',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[500],
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                    const SizedBox(width: 24),
                    GestureDetector(
                      onTap: () {},
                      child: Text(
                        'Privacidad',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[500],
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            );
          }
        },
      ),
    );
  }

  double _getResponsiveFontSize(
    BuildContext context,
    double mobile,
    double desktop,
  ) {
    double screenWidth = MediaQuery.of(context).size.width;
    if (screenWidth > 800) {
      return desktop;
    } else if (screenWidth > 600) {
      return mobile + (desktop - mobile) * 0.5;
    } else {
      return mobile;
    }
  }

  void _submitForm() {
    // Aquí puedes implementar la lógica para enviar el formulario
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Mensaje enviado correctamente'),
        backgroundColor: Colors.green,
      ),
    );

    // Limpiar formulario
    _nombreController.clear();
    _emailController.clear();
    _asuntoController.clear();
    _mensajeController.clear();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _nombreController.dispose();
    _emailController.dispose();
    _asuntoController.dispose();
    _mensajeController.dispose();
    super.dispose();
  }
}
