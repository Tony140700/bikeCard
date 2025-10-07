import { LightningElement, api } from 'lwc';
import getContactsPaginatedNoCache from '@salesforce/apex/ContactController.getContactsPaginatedNoCache';
import getContactsPaginated from '@salesforce/apex/ContactController.getContactsPaginated';

// Etiqueta personalizada
import CARD_TITLE from '@salesforce/label/c.RelatedContactsTitle';

// Recurso estático
import contactIcon from '@salesforce/resourceUrl/contactIcon';

// Toast
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

export default class ContactList extends LightningElement {
    @api recordId;

    contacts = [];
    pageNumber = 1;
    totalPages = 1;
    pageSize = 5;

    sortBy = 'Name';
    sortDirection = 'ASC';
    searchKey = '';

    // Label e ícono para usar en HTML
    cardTitle = CARD_TITLE;
    iconUrl = contactIcon;

    columns = [
        { label: 'Nombre', fieldName: 'Name', sortable: true },
        { label: 'Cargo', fieldName: 'Title', sortable: true },
        { label: 'Correo', fieldName: 'Email', type: 'email', sortable: true }
    ];

   hasRendered = false;

   renderedCallback() {
    if (!this.hasRendered && this.recordId) {
        this.hasRendered = true;
        console.log('recordId disponible en renderedCallback:', this.recordId);
        this.loadContacts();
    }
}


  loadContacts(showToast = false, forceNoCache = false) {
    if (!this.recordId) {
        console.warn('El recordId aún no está disponible. No se puede cargar contactos.');
        return;
    }

    const methodToCall = forceNoCache ? getContactsPaginatedNoCache : getContactsPaginated;

    methodToCall({
        accountId: this.recordId,
        pageSize: this.pageSize,
        pageNumber: this.pageNumber,
        searchKey: this.searchKey,
        sortBy: this.sortBy,
        sortDirection: this.sortDirection
    }).then(result => {
        this.contacts = result.contacts;
        this.totalPages = result.totalPages;

        if (showToast) {
            this.dispatchEvent(new ShowToastEvent({
                title: 'Actualizado',
                message: 'Los contactos han sido actualizados correctamente.',
                variant: 'success'
            }));
        }
    }).catch(error => {
        console.error('Error cargando contactos:', error);
        if (showToast) {
            this.dispatchEvent(new ShowToastEvent({
                title: 'Error',
                message: 'No se pudieron actualizar los contactos.',
                variant: 'error'
            }));
        }
    });
}


    handleSearchInput(event) {
        this.searchKey = event.target.value;
        this.pageNumber = 1;
        this.loadContacts();
    }

    handleSort(event) {
        const { fieldName, sortDirection } = event.detail;
        this.sortBy = fieldName;
        this.sortDirection = sortDirection.toUpperCase();
        this.pageNumber = 1;
        this.loadContacts();
    }

    handlePrevious() {
        if (this.pageNumber > 1) {
            this.pageNumber--;
            this.loadContacts();
        }
    }

    handleNext() {
        if (this.pageNumber < this.totalPages) {
            this.pageNumber++;
            this.loadContacts();
        }
    }

    handleRefresh() {
      this.loadContacts(true,true);
  }

    get isFirstPage() {
        return this.pageNumber === 1;
    }

    get isLastPage() {
        return this.pageNumber === this.totalPages;
    }
}
