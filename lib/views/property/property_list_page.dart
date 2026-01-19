import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../models/property.dart';
import '../../viewmodels/property_viewmodel.dart';
import '../../drawer_navigation.dart';

class PropertyListPage extends StatefulWidget {
  const PropertyListPage({super.key});

  @override
  State<PropertyListPage> createState() => _PropertyListPageState();
}

class _PropertyListPageState extends State<PropertyListPage> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PropertyViewModel>().loadItems();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<PropertyViewModel>(
      builder: (context, viewModel, child) {
        return Scaffold(
          drawer: AppDrawer(),
      backgroundColor: const Color(0xFFFFFFFF),
      appBar: AppBar(
        title: Row(
          children: [
            Icon(Icons.inventory_2, size: 20),
            const SizedBox(width: 8),
            Text('Property'),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: ElevatedButton.icon(
              onPressed: () => context.go('/property/create'),
              icon: const Icon(Icons.add, size: 16),
              label: const Text('Add Property'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              ),
            ),
          ),
        ],
      ),
      body: viewModel.isLoading
          ? const Center(
              child: CircularProgressIndicator(color: Color(0xFF000000)),
            )
          : viewModel.errorMessage != null
              ? Center(
                  child: Card(
                    margin: const EdgeInsets.all(24),
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.error_outline, size: 48, color: Color(0xFFEF4444)),
                          const SizedBox(height: 16),
                          Text(
                            viewModel.errorMessage!,
                            style: const TextStyle(fontSize: 16, color: Color(0xFF374151)),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 24),
                          ElevatedButton.icon(
                            onPressed: viewModel.loadItems,
                            icon: const Icon(Icons.refresh, size: 16),
                            label: const Text('Try Again'),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              : Column(
                  children: [
                    // Search Section
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: const BoxDecoration(
                        border: Border(
                          bottom: BorderSide(color: Color(0xFFE5E7EB), width: 1),
                        ),
                      ),
                      child: StatefulBuilder(
                        builder: (context, setSearchState) {
                          return TextField(
                            controller: _searchController,
                            decoration: InputDecoration(
                              hintText: 'Search propertys...',
                              prefixIcon: const Icon(Icons.search, size: 20, color: Color(0xFF6B7280)),
                              suffixIcon: _searchController.text.isNotEmpty
                                  ? IconButton(
                                      icon: const Icon(Icons.close, size: 20, color: Color(0xFF6B7280)),
                                      onPressed: () {
                                        _searchController.clear();
                                        _filterItems("", viewModel);
                                        setSearchState(() {});
                                      },
                                    )
                                  : null,
                            ),
                            onChanged: (query) {
                              _filterItems(query, viewModel);
                              setSearchState(() {});
                            },
                          );
                        },
                      ),
                    ),
                    // List Section
                    Expanded(
                      child: viewModel.filteredItems.isEmpty
                          ? Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.inventory_2, size: 64, color: const Color(0xFF9CA3AF)),
                                  const SizedBox(height: 16),
                                  Text(
                                    'No propertys found',
                                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Color(0xFF374151)),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    _searchController.text.isNotEmpty
                                        ? 'Try adjusting your search terms'
                                        : 'Get started by creating your first property',
                                    style: const TextStyle(color: Color(0xFF6B7280)),
                                  ),
                                  if (_searchController.text.isEmpty) ...[
                                    const SizedBox(height: 24),
                                    ElevatedButton.icon(
                                      onPressed: () => context.go('/property/create'),
                                      icon: const Icon(Icons.add, size: 16),
                                      label: const Text('Add Property'),
                                    ),
                                  ],
                                ],
                              ),
                            )
                          : 
                              
                              
                              
                              
                              
                              
                              ListView.separated(
                                padding: const EdgeInsets.all(16),
                                itemCount: viewModel.filteredItems.length + 1,
                                separatorBuilder: (context, index) => const SizedBox(height: 12),
                                itemBuilder: (context, index) {
                                  if (index == viewModel.filteredItems.length) {
                                                                      return Padding(
                                      padding: const EdgeInsets.all(16.0),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          IconButton(
                                            onPressed: viewModel.currentPage > 0 ? () => viewModel.previousPage() : null,
                                            icon: const Icon(Icons.chevron_left),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.symmetric(horizontal: 16.0),
                                            child: Text('Page ${viewModel.currentPage + 1}'),
                                          ),
                                          IconButton(
                                            onPressed: viewModel.hasMore ? () => viewModel.nextPage() : null,
                                            icon: const Icon(Icons.chevron_right),
                                          ),
                                        ],
                                      ),
                                    );
                                  
                                  }

                                  final item = viewModel.filteredItems[index];
                                  return Card(
                                  child: InkWell(
                                    borderRadius: BorderRadius.circular(8),
                                    onTap: () => context.go('/property/show/${item.id}'),
                                    child: Padding(
                                      padding: const EdgeInsets.all(16),
                                      child: Row(
                                        children: [
                                          Container(
                                            width: 40,
                                            height: 40,
                                            decoration: BoxDecoration(
                                              color: const Color(0xFFF9FAFB),
                                              borderRadius: BorderRadius.circular(8),
                                              border: Border.all(color: const Color(0xFFE5E7EB)),
                                            ),
                                            child: Icon(Icons.inventory_2, size: 20, color: const Color(0xFF374151)),
                                          ),
                                          const SizedBox(width: 12),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  item.title.toString(),
                                                  style: const TextStyle(
                                                    fontSize: 16,
                                                    fontWeight: FontWeight.w600,
                                                    color: Color(0xFF111827),
                                                  ),
                                                ),
                                                const SizedBox(height: 4),
                                                Text(
                                                  item.description.toString(),
                                                  style: const TextStyle(
                                                    fontSize: 14,
                                                    color: Color(0xFF6B7280),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          PopupMenuButton<String>(
                                            icon: const Icon(Icons.more_vert, size: 20, color: Color(0xFF6B7280)),
                                            onSelected: (value) {
                                              if (value == 'edit') {
                                                context.go('/property/edit/${item.id}');
                                              } else if (value == 'delete') {
                                                _showDeleteDialog(item);
                                              }
                                            },
                                            itemBuilder: (context) => [
                                              const PopupMenuItem(
                                                value: 'edit',
                                                child: Row(
                                                  children: [
                                                    Icon(Icons.edit, size: 16, color: Color(0xFF374151)),
                                                    SizedBox(width: 8),
                                                    Text('Edit'),
                                                  ],
                                                ),
                                              ),
                                              const PopupMenuItem(
                                                value: 'delete',
                                                child: Row(
                                                  children: [
                                                    Icon(Icons.delete, size: 16, color: Color(0xFFEF4444)),
                                                    SizedBox(width: 8),
                                                    Text('Delete', style: TextStyle(color: Color(0xFFEF4444))),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                      ),
                              
                    
                  ],
                ),
        );
      },
    );
  }

  void _filterItems(String query, PropertyViewModel viewModel) {
    viewModel.searchItems(query);
    setState(() {});
  }

  void _showDeleteDialog(Property item) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFFFFFFFF),
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: const BorderSide(color: Color(0xFFE5E7EB)),
        ),
        title: const Text(
          'Delete Property',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Color(0xFF111827),
          ),
        ),
        content: const Text(
          'Are you sure you want to delete this property? This action cannot be undone.',
          style: TextStyle(
            fontSize: 14,
            color: Color(0xFF6B7280),
          ),
        ),
        actions: [
          OutlinedButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          const SizedBox(width: 8),
          ElevatedButton(
            onPressed: () async {
              Navigator.of(context).pop();
              await context.read<PropertyViewModel>().deleteItem(item.id);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFEF4444),
              foregroundColor: const Color(0xFFFFFFFF),
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }}
