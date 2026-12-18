import { LightningElement, api } from 'lwc';

export default class Rudransh extends LightningElement {

    @api msgToChild;
    
    handleChange(event){
        const msgtoparent = event.target.value;
        console.log('msgToParent >>>>>> '+msgtoparent);
        // const demoevent = new CustomEvent('mycustomevent',{
        //     detail : msgtoparent
        // });
        // this.dispatchEvent(demoevent);

        this.dispatchEvent(new CustomEvent('mycustomevent',{
            detail : msgtoparent
        }));
    }
}