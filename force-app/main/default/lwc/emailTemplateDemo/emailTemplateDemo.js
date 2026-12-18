import { LightningElement } from 'lwc';
import myQuillResource from '@salesforce/resourceUrl/updatedquill';
import { loadScript, loadStyle } from 'lightning/platformResourceLoader';

export default class EmailTemplateDemo extends LightningElement {

    tempName;
    tempSubject;
    tempBody;
    quillInitialized = false;
    shouldInitialize = false;

    //static renderMode = 'light'; // use light DOM


    // This configuration object customizes the Quill editor's appearance and functionality.
    quillOptions = {
        // The theme to use. 'snow' is the most common.
        theme: 'snow',

        // Modules define the editor's features. Here we're customizing the toolbar.
        modules: {
            toolbar: [
                [{ 'header': [1, 2, 3, false] }], // Headers 1, 2, 3, and normal text
                ['bold', 'italic', 'underline'], // Basic text formatting
                ['blockquote', 'code-block'], // Blockquote and code block
                [{ 'indent': '-1'}, { 'indent': '+1' }], // Indentation
                [{ 'list': 'ordered'}, { 'list': 'bullet' }], // Ordered and unordered lists
                [{ 'direction': 'rtl'},{ 'align': [] }], // Text direction and alignment
                [{ 'color': [] }, { 'background': [] }], // Font color and background
                ['link', 'image'], // Insert link and image
                ['clean'] // Remove all formatting
            ]
        }
    };


    renderedCallback() {
            if (this.quillInitialized) return;
            this.quillInitialized = true;

            Promise.all([
                loadScript(this, myQuillResource + '/quill.js'),
                loadStyle(this, myQuillResource + '/quill.snow.css')
            ])
            .then(() => {
                console.log('Quil Loaded...');
                console.log('this.shouldInitialize ==>',this.shouldInitialize);
                // if (this.shouldInitialize){
                //     const editor = this.template.querySelector('.editor');
                //         if(editor && window.Quill){
                //             this.quill = new window.Quill(editor, this.quillOptions);
                //             this.shouldInitialize = false;
                //         }
                // }

                const editor = this.template.querySelector('.editor');
                if (editor && window.Quill) {
                    this.quill = new window.Quill(editor, this.quillOptions);

                    // Optional: Listen to changes
                    this.quill.on('text-change', () => {
                        this.tempBody = this.quill.root.innerHTML;
                    });

                    console.log('Quill initialized');
                }

                const selection = this.quill.getSelection();
                console.log('selection ==> ',selection);
                if (selection) {
                    this.quill.format('align', 'center'); // or whatever formatting
                }
            })
            .catch(error => {
                console.error('Failed to load Quill resources', error);
            });
    
        }


    handleTemplateName(event){  
        this.tempName = event.target.value;
    }

    handleSubject(event){
        this.tempSubject = event.target.value;
    }

    handleChange(event){
        this.tempBody = event.target.value;
    }
}