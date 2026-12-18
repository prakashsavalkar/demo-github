import { LightningElement } from 'lwc';

export default class P2cParentComponent extends LightningElement {
    carouselData=[
        {
        src:"https://pletratech.com/wp-content/uploads/2022/10/logo-1.png",
        header:"First Card",
        description:"First card is Cat Image."
        },
        {
        src:"https://i.pinimg.com/280x280_RS/f7/f4/61/f7f461fdd7382b3d6a197349cafa7ca3.jpg",
        header:"Second Card",
        description:"Second card is Scenary Image."
        },
        {
        src:"https://images-wixmp-ed30a86b8c4ca887773594c2.wixmp.com/f/d78a0b95-fa59-41e0-801e-ecb0a95cd6ab/defbw62-ac3eaf29-1222-4e23-acd1-83c455d2a0ba.png/v1/crop/w_247,h_350,x_0,y_0,scl_0.15626969124134,q_70,strp/salesforce_development_company_by_pletratech_defbw62-350t.jpg?token=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJzdWIiOiJ1cm46YXBwOjdlMGQxODg5ODIyNjQzNzNhNWYwZDQxNWVhMGQyNmUwIiwiaXNzIjoidXJuOmFwcDo3ZTBkMTg4OTgyMjY0MzczYTVmMGQ0MTVlYTBkMjZlMCIsIm9iaiI6W1t7ImhlaWdodCI6Ijw9MTgxMSIsInBhdGgiOiJcL2ZcL2Q3OGEwYjk1LWZhNTktNDFlMC04MDFlLWVjYjBhOTVjZDZhYlwvZGVmYnc2Mi1hYzNlYWYyOS0xMjIyLTRlMjMtYWNkMS04M2M0NTVkMmEwYmEucG5nIiwid2lkdGgiOiI8PTEyODAifV1dLCJhdWQiOlsidXJuOnNlcnZpY2U6aW1hZ2Uub3BlcmF0aW9ucyJdfQ.tDyGBBFEvNexl5EmEBtbMnSnCJtCyBQqIHbIid59mF0",
        header:"Third Card",
        description:"Third card Grass Image."
        }
    ]
    percentage=10
    changeHandler(event){
        console.log(this.percentage)
        this.percentage = event.target.value
    }
    handleClick(event){
        this.template.querySelector('c-p2c-slider-component').resetSlider()
    }
    
}