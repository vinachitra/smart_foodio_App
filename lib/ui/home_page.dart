import 'package:flutter/material.dart';
import 'package:smart_foodio_app/controller/meals_controller.dart';
import 'package:smart_foodio_app/controller/lite_rt_controller.dart';
import 'package:smart_foodio_app/model/nutrition.dart';
import 'package:smart_foodio_app/services/image_classification_service.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          // todo-03-controller-04: add dependency injection
          child: MultiProvider(
            providers: [
              ChangeNotifierProvider(create: (context) => BedroomsController()),
              ChangeNotifierProvider(
                create: (context) => BathroomsController(),
              ),
              ChangeNotifierProvider(create: (context) => FloorsController()),
              Provider(create: (context) => LiteRtService()..initModel()),
              ChangeNotifierProvider(
                create: (context) => LiteRtController(context.read()),
              ),
            ],
            child: _HomeBody(),
          ),
        ),
      ),
    );
  }
}

class _HomeBody extends StatefulWidget {
  const _HomeBody();

  @override
  State<_HomeBody> createState() => _HomeBodyState();
}

class _HomeBodyState extends State<_HomeBody> {
  late final sqftController = TextEditingController();
  // todo-04-ui-01: add controller and close it in dispose function
  late final liteRtController = context.read<LiteRtController>();

  @override
  void dispose() {
    sqftController.dispose();
    liteRtController.close();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: 8,
      children: [
        Text(
          'House Price Predictor',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        SizedBox(height: 8),
        FormFieldCounter(
          titleField: "Floors",
          number: context.select<FloorsController, double>(
                (provider) => provider.value,
          ),
          onIncrement: () => context.read<FloorsController>().increment(),
          onDecrement: () => context.read<FloorsController>().decrement(),
        ),
        FormFieldCounter(
          titleField: "Bedrooms",
          number: context.select<BedroomsController, double>(
                (provider) => provider.value,
          ),
          onIncrement: () => context.read<BedroomsController>().increment(),
          onDecrement: () => context.read<BedroomsController>().decrement(),
        ),
        FormFieldCounter(
          titleField: "Bathrooms",
          number: context.select<BathroomsController, double>(
                (provider) => provider.value,
          ),
          onIncrement: () => context.read<BathroomsController>().increment(),
          onDecrement: () => context.read<BathroomsController>().decrement(),
        ),
        FormFieldFreeNumber(
          titleField: "Square Feet Lot",
          controller: sqftController,
        ),
        SizedBox(height: 8),
        FilledButton(
          onPressed: () {
            // todo-04-ui-02: add callback to run the inference
            final nutrition = Nutritrion(
              floors: context.read<FloorsController>().value,
              bedrooms: context.read<BedroomsController>().value,
              bathrooms: context.read<BathroomsController>().value,
              sqftLot: double.tryParse(sqftController.text) ?? 0,
            );

            liteRtController.runInference(houseDetail);
          },
          child: Text("Prediksi Harga Rumah"),
        ),
        SizedBox(height: 8),
        // todo-04-ui-03: consume the state using Consumer
        Consumer<LiteRtController>(
          builder: (_, value, __) {
            final price = NumberFormat().format(value.number);
            return Text(
              "\$$price",
              style: Theme.of(context).textTheme.displaySmall,
            );
          },
        ),
      ],
    );
  }
}