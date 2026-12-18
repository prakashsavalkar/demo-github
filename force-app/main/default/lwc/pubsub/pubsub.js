const store = {};
/**
* subscribers a callback for an event
*  @param {string} eventName - Name of the event to Listen for
*  @param {function} callback - function to invoke when said event is fired
*/
const subscribe = (eventName, callback)=>{
    if(!store[eventName]) {
        store[eventName] = new Set();
    }
    store[eventName].add(callback);
};

/**
* unsubscribe a callback for an event
*  @param {string} eventName - Name of the event to unsubscribe from
*  @param {function} callback - function to unsubscribe
*/
const unsubscribe = (eventName, callback)=>{
    if(store[eventName]) {
        store[eventName].delete(callback);
    }
};

/**
* publish an event to Listeners
*  @param {string} eventName - Name of the event to publish
*  @param {*} payload - Payload of the event to publish
*/
const publish = (eventName, payload) => {
    if(store[eventName]) {
        store[eventName].forEach(callback => {
            try{
                callback(payload);
            } catch(error){
                console.error(error);
            }
        });
    }
};

export default {
    subscribe,
    unsubscribe,
    publish
};