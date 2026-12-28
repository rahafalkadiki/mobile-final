import 'package:material_ui/material_ui.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'login_page.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final background = Theme.of(context).scaffoldBackgroundColor;

    void goToLogin() => Navigator.pushReplacement(
        context, MaterialPageRoute(builder: (_) => const LoginPage()));

    PageViewModel page(int number, IconData icon) => PageViewModel(
          title: context.tr('onboard_title_$number'),
          body: context.tr('onboard_body_$number'),
          image: Center(child: Icon(icon, size: 150, color: colors.primary)),
          decoration: PageDecoration(pageColor: background),
        );

    return IntroductionScreen(
      pages: [
        page(1, Icons.sports_esports_rounded),
        page(2, Icons.favorite_rounded),
        page(3, Icons.star_rounded),
      ],
      showSkipButton: true,
      skip: Text(context.tr('skip')),
      next: Text(context.tr('next')),
      done: Text(context.tr('done')),
      onSkip: goToLogin,
      onDone: goToLogin,
      globalBackgroundColor: background,
    );
  }
}
