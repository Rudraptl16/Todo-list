import SwiftUI

struct FilterView: View {

    @ObservedObject var viewModel: TodoViewModel

    var body: some View {

        ScrollView(
            .horizontal,
            showsIndicators: false
        ) {

            HStack(spacing: 8) {

                ForEach(
                    TodoViewModel.Filter.allCases
                ) { filter in

                    Button {

                        viewModel.filter = filter

                    } label: {

                        Text(filter.rawValue)
                            .font(
                                .system(
                                    size: 13,
                                    weight: .semibold
                                )
                            )
                            .foregroundStyle(
                                viewModel.filter == filter
                                    ? .white
                                    : .primary
                            )
                            .padding(
                                .horizontal,
                                14
                            )
                            .padding(
                                .vertical,
                                9
                            )
                            .background(
                                viewModel.filter == filter
                                    ? AppColors.accent
                                    : Color.gray.opacity(0.12)
                            )
                            .clipShape(Capsule())
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }
}
