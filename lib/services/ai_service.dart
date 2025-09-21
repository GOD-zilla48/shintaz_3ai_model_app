import 'dart:io';
import 'package:tflite_flutter/tflite_flutter.dart';
import 'package:image/image.dart' as img;

class TwoModelEnsemble {
  List<Interpreter> _models = [];
  bool _isLoaded = false;

  Future<void> loadEnsemble() async {
    try {
      _models.add(await Interpreter.fromAsset('assets/models/digit_model.tflite'));
      print('✅ Model 1: Original MNIST loaded');
      _logModelDetails(0);

      _models.add(await Interpreter.fromAsset('assets/models/lenet_digit_model.tflite'));
      print('✅ Model 2: LeNet-5 loaded');
      _logModelDetails(1);

      _models.add(await Interpreter.fromAsset('assets/models/mobilenet_v2_mnist.tflite'));
      print('✅ Model 3: MobileNetV2 loaded');
      _logModelDetails(2);

      _isLoaded = true;
      print('🤖 3-Model Ensemble ready! (80-90% accuracy expected)');
    } catch (e) {
      print('❌ Error loading ensemble: $e');
      rethrow;
    }
  }

  bool get isLoaded => _isLoaded;

  void _logModelDetails(int modelIdx) {
    final inputShape = _models[modelIdx].getInputTensor(0).shape;
    final outputShape = _models[modelIdx].getOutputTensor(0).shape;
    print('📏 Model ${modelIdx + 1} input shape: $inputShape');
    print('📏 Model ${modelIdx + 1} output shape: $outputShape');
  }

  List<List<List<List<double>>>> _preprocessImage(File imageFile) {
    try {
      final imageBytes = imageFile.readAsBytesSync();
      final image = img.decodeImage(imageBytes);
      if (image == null) throw Exception('Cannot decode image');

      final resized = img.copyResize(image, width: 28, height: 28);
      final gray = img.grayscale(resized);

      final input = List.generate(1, (batch) =>
          List.generate(28, (y) =>
              List.generate(28, (x) => [img.getLuminance(gray.getPixel(x, y)).toDouble() / 255.0])));
      print('🔍 Input tensor created: [1, 28, 28, 1]');
      return input;
    } catch (e) {
      print('❌ Error preprocessing image: $e');
      rethrow;
    }
  }

  Future<Map<String, dynamic>> predictWithThreeModels(File imageFile) async {
    if (!_isLoaded || _models.length != 3) throw Exception('3-Model Ensemble not loaded');

    final input = _preprocessImage(imageFile);
    final votes = List.filled(10, 0);
    final modelConfidences = <String, double>{};
    final modelPredictions = <String, int>{}; // Store individual predictions

    print('🤖 Running 3-model ensemble...');

    for (int modelIdx = 0; modelIdx < 3; modelIdx++) {
      try {
        final output = List.filled(1 * 10, 0.0).reshape([1, 10]);
        _models[modelIdx].run(input, output);
        final predictions = output[0] as List<double>;

        final maxConfidence = predictions.reduce((a, b) => a > b ? a : b);
        final predictedDigit = predictions.indexOf(maxConfidence);

        votes[predictedDigit]++;
        modelConfidences['Model ${modelIdx + 1}'] = maxConfidence * 100;
        modelPredictions['Model ${modelIdx + 1}'] = predictedDigit; // Store prediction

        print('   Model ${modelIdx + 1}: digit=$predictedDigit (${(maxConfidence * 100).toStringAsFixed(1)}%)');
      } catch (e) {
        print('   Model ${modelIdx + 1} failed: $e');
      }
    }

    final winningDigit = votes.indexOf(votes.reduce((a, b) => a > b ? a : b));
    final agreement = (votes[winningDigit] / 3 * 100).toStringAsFixed(0);

    double totalConfidence = 0.0;
    int validModels = 0;
    for (int modelIdx = 0; modelIdx < 3; modelIdx++) {
      final modelKey = 'Model ${modelIdx + 1}';
      if (modelConfidences.containsKey(modelKey)) {
        totalConfidence += modelConfidences[modelKey]!;
        validModels++;
      }
    }
    final ensembleConfidence = validModels > 0
        ? (totalConfidence / validModels).toStringAsFixed(1)
        : '0.0';

    print('🎯 3-MODEL ENSEMBLE: digit=$winningDigit, confidence=$ensembleConfidence%, agreement=$agreement%');

    return {
      'digit': winningDigit,
      'confidence': ensembleConfidence,
      'agreement': agreement,
      'model1Digit': modelPredictions['Model 1'] ?? -1, // Individual predictions
      'model1Confidence': modelConfidences['Model 1']?.toStringAsFixed(1) ?? '0.0',
      'model2Digit': modelPredictions['Model 2'] ?? -1,
      'model2Confidence': modelConfidences['Model 2']?.toStringAsFixed(1) ?? '0.0',
      'model3Digit': modelPredictions['Model 3'] ?? -1, // Third model prediction
      'model3Confidence': modelConfidences['Model 3']?.toStringAsFixed(1) ?? '0.0',
    };
  }

  void dispose() {
    for (final model in _models) model.close();
    _models.clear();
    _isLoaded = false;
  }
}