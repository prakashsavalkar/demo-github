({
    handleMessage : function(component, message) {
        if(message != null && message.getParam("lmsData") != null){
            component.set("v.messageRecieved", message.getParam("lmsData").value)
        }
    },

    inputHandler : function(component, event) {
        console.log(event.target.value)
        component.set("v.messageValue", event.target.value)    //Storing input value in property
    },

    publishMessage : function(component) {      //on click of button we have to publish message
        let msg = component.get("v.messageValue") // First we will get the message value from component and store in a variable
        let message={                              // Into the channel the payload data or message needs to be passed 
            lmsData:{                              // lmsData is the field which is defined in the message channel where our message will be available
                value:msg                          // finally will store this message in another variable message which is the arguement for publish message
            }
        } 
        component.find("SampleMessageChannel").publish(message) //in order to publish our message here we are calling instance of message channel & then passing the message
    }
})