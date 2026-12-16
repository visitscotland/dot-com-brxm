package com.visitscotland.org.model;

import com.visitscotland.hippo.org.beans.Contact;
import com.visitscotland.hippo.org.beans.ContactList;

import java.util.List;

public class ContactListModule extends BaseModule<ContactList> {

    private List<Contact> items;
    private String title;

    public List<Contact> getItems() {
        return items;
    }

    public void setItems(List<Contact> items) {
        this.items = items;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }
}
