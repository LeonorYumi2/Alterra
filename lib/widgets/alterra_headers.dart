import 'package:material_ui/material_ui.dart';

import '../theme/alterra_theme.dart';
import 'alterra_brand.dart';

/// Encabezado editorial personalizado para el catálogo principal de Alterra.
class AlterraCatalogHeader extends StatelessWidget {
  const AlterraCatalogHeader({
    super.key,
    required this.destinationCount,
    required this.countryCount,
  });

  final int destinationCount;
  final int countryCount;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AlterraColors.eucalyptus,
        border: Border(
          bottom: BorderSide(color: AlterraColors.eucalyptusBorder, width: 1),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const AlterraWordmark(),
                      const Spacer(),
                      _EditorialMetric(
                        value: '$destinationCount',
                        label: 'destinos',
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        child: Text(
                          '·',
                          style: TextStyle(
                            color: AlterraColors.sandGold,
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      _EditorialMetric(value: '$countryCount', label: 'países'),
                    ],
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'El mundo por descubrir',
                    style: TextStyle(
                      fontFamily: 'serif',
                      fontSize: 27,
                      fontWeight: FontWeight.w700,
                      height: 1.12,
                      letterSpacing: -0.5,
                      color: AlterraColors.limestone,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Paisajes alpinos, volcanes andinos y patrimonio vivo en una guía editorial.',
                    softWrap: true,
                    style: TextStyle(
                      fontSize: 13.5,
                      height: 1.4,
                      color: AlterraColors.mist,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _EditorialMetric extends StatelessWidget {
  const _EditorialMetric({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: '$value ',
            style: const TextStyle(
              color: AlterraColors.limestone,
              fontWeight: FontWeight.w700,
              fontFeatures: [FontFeature.tabularFigures()],
            ),
          ),
          TextSpan(
            text: label,
            style: const TextStyle(
              color: AlterraColors.mist,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
      style: const TextStyle(fontSize: 13.5, height: 1.2),
    );
  }
}

/// Encabezado editorial compacto para la vista de detalle de un destino.
class AlterraDetailHeader extends StatelessWidget {
  const AlterraDetailHeader({
    super.key,
    required this.index,
    required this.total,
  });

  final int index;
  final int total;

  @override
  Widget build(BuildContext context) {
    final current = index.toString().padLeft(2, '0');
    final count = total.toString().padLeft(2, '0');

    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AlterraColors.eucalyptus,
        border: Border(
          bottom: BorderSide(color: AlterraColors.eucalyptusBorder, width: 1),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 20, 10),
              child: Row(
                children: [
                  IconButton(
                    tooltip: MaterialLocalizations.of(context)
                        .backButtonTooltip,
                    onPressed: () => Navigator.of(context).maybePop(),
                    icon: const Icon(Icons.arrow_back_rounded),
                    color: AlterraColors.limestone,
                  ),
                  const SizedBox(width: 4),
                  const AlterraWordmark(compact: true),
                  const Spacer(),
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: current,
                          style: const TextStyle(
                            color: AlterraColors.limestone,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        TextSpan(
                          text: ' / $count',
                          style: const TextStyle(
                            color: AlterraColors.mist,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    style: const TextStyle(
                      fontFamily: 'serif',
                      fontSize: 14.5,
                      letterSpacing: 0.4,
                      fontFeatures: [FontFeature.tabularFigures()],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
