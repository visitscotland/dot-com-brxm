package com.visitscotland.org.factory;

import com.visitscotland.org.brxm.HippoUtils;
import com.visitscotland.hippo.org.beans.Contact;
import com.visitscotland.hippo.org.beans.ContactList;
import com.visitscotland.org.model.ContactListModule;

import javax.jcr.Node;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;

public class ContactListFactory {

    //TODO: To be Converted to a Spring Component
    private HippoUtils utils = new HippoUtils();

    public ContactListModule getModule(ContactList document){
        ContactListModule module = new ContactListModule();

        module.setDocument(document);
        module.setTitle(document.getTitle());
        module.setItems(getContacts(document.getContactsFolder().getNode()));

        return module;
    }

    private List<Contact> getContacts(Node folder){
        List<Contact> contacts = utils.getDocumentsInFolder(folder, Contact.class, "bloat:Contact");
        Collections.sort(contacts, (c1, c2) ->(c1.getLastname().equals(c2.getLastname())?
                c1.getName().compareTo(c2.getName()):c1.getLastname().compareTo(c2.getLastname())));
        return contacts;
    }

}
