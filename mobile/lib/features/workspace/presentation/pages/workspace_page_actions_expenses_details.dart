part of 'workspace_page.dart';

extension _WorkspacePageExpensesDetailsActions on _WorkspacePageState {
  List<_ExpenseShareLine> _buildExpenseShareLines({
    required TripExpense expense,
    required List<ExpenseParticipant> participants,
    required String payerName,
  }) {
    final lines = ExpenseMath.buildShareLines(
      amount: expense.amount,
      payerId: expense.paidById,
      payerName: payerName,
      participants: participants,
      fallbackUserName: (userId) => context.l10n.userWithId(userId),
    );
    return lines
        .map(
          (line) => _ExpenseShareLine(
            userId: line.userId,
            nickname: line.nickname,
            paid: line.paid,
            owes: line.owes,
            isPayer: line.isPayer,
          ),
        )
        .toList(growable: false);
  }
}
