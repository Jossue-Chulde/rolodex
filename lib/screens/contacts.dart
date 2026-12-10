import 'package:cupertino_ui/cupertino_ui.dart';

import '../data/contact.dart';
import '../data/contact_group.dart';
import '../main.dart';

class ContactListsPage extends StatelessWidget {
  const ContactListsPage({super.key, required this.listId});

  final int listId;

  @override
  Widget build(BuildContext context) {
    return _ContactListView(listId: listId);
  }
}

class ContactListDetail extends StatelessWidget {
  const ContactListDetail({super.key, required this.listId});

  final int listId;

  @override
  Widget build(BuildContext context) {
    return _ContactListView(listId: listId, automaticallyImplyLeading: false);
  }
}

class _ContactListView extends StatelessWidget {
  const _ContactListView({
    required this.listId,
    this.automaticallyImplyLeading = true,
  });

  final int listId;
  final bool automaticallyImplyLeading;

  String _formatFullName(Contact contact) {
    final parts = <String>[
      contact.firstName,
      if (contact.middleName != null && contact.middleName!.isNotEmpty)
        contact.middleName!,
      contact.lastName,
      if (contact.suffix != null && contact.suffix!.isNotEmpty) contact.suffix!,
    ];
    return parts.join(' ');
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.extraLightBackgroundGray,
      child: ValueListenableBuilder<List<ContactGroup>>(
        valueListenable: contactGroupsModel.listsNotifier,
        builder: (context, contactLists, child) {
          final contactList = contactGroupsModel.findContactList(listId);
          final groupedContacts = contactList.alphabetizedContacts;

          return CustomScrollView(
            slivers: [
              CupertinoSliverNavigationBar(
                largeTitle: Text(contactList.title),
                automaticallyImplyLeading: automaticallyImplyLeading,
              ),
              if (groupedContacts.isEmpty)
                const SliverFillRemaining(
                  child: Center(
                    child: Text(
                      'No contacts',
                      style: TextStyle(color: CupertinoColors.secondaryLabel),
                    ),
                  ),
                )
              else
                for (final entry in groupedContacts.entries)
                  SliverToBoxAdapter(
                    child: CupertinoListSection.insetGrouped(
                      header: Text(entry.key),
                      children: [
                        for (final contact in entry.value)
                          CupertinoListTile(
                            title: Text(_formatFullName(contact)),
                          ),
                      ],
                    ),
                  ),
            ],
          );
        },
      ),
    );
  }
}