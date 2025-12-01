import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../injection_container.dart';
import '../bloc/credit_bloc.dart';
import '../widgets/credit_card.dart';
import 'credit_form_page.dart';

class CreditsListPage extends StatelessWidget {
  final int? studentId;

  const CreditsListPage({
    super.key,
    this.studentId,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<CreditBloc>()..add(GetAllCreditsEvent()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Créditos'),
          elevation: 0,
        ),
        body: BlocListener<CreditBloc, CreditState>(
          listener: (context, state) {
            if (state is CreditCreated || state is CreditUpdated || state is CreditDeleted) {
              context.read<CreditBloc>().add(GetAllCreditsEvent());
            }
          },
          child: BlocBuilder<CreditBloc, CreditState>(
            builder: (context, state) {
              if (state is CreditLoading) {
                return const Center(child: CircularProgressIndicator());
              } else if (state is CreditError) {
                return Center(child: Text(state.message));
              } else if (state is CreditsLoaded) {
                if (state.credits.isEmpty) {
                  return const Center(child: Text('No hay créditos registrados'));
                }
                return Column(
                  children: [
                    Container(
                      color: Colors.blue.shade50,
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Promedio General:',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            _calculateAverage(state.credits).toStringAsFixed(2),
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: _calculateAverage(state.credits) >= 3.0
                                  ? Colors.green
                                  : Colors.red,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: ListView.builder(
                        itemCount: state.credits.length,
                        itemBuilder: (context, index) {
                          final credit = state.credits[index];
                          return CreditCard(
                            credit: credit,
                            onEdit: () {
                              final bloc = context.read<CreditBloc>();
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (newContext) => BlocProvider.value(
                                    value: bloc,
                                    child: CreditFormPage(credit: credit),
                                  ),
                                ),
                              );
                            },
                            onDelete: () {
                              context
                                  .read<CreditBloc>()
                                  .add(DeleteCreditEvent(credit.creditId!));
                            },
                          );
                        },
                      ),
                    ),
                  ],
                );
              }
              return const Center(child: Text('Iniciando...'));
            },
          ),
        ),
        floatingActionButton: Builder(
          builder: (context) => FloatingActionButton(
            onPressed: () {
              final bloc = context.read<CreditBloc>();
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (newContext) => BlocProvider.value(
                    value: bloc,
                    child: const CreditFormPage(),
                  ),
                ),
              );
            },
            child: const Icon(Icons.add),
          ),
        ),
      ),
    );
  }

  double _calculateAverage(List credits) {
    if (credits.isEmpty) return 0.0;
    double sum = 0;
    for (var credit in credits) {
      sum += credit.grade;
    }
    return sum / credits.length;
  }
}
