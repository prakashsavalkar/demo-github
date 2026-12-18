import { LightningElement } from 'lwc';

export default class TemplateLooping extends LightningElement {
    industry = ["Banking", "Information Technology", "Manufacturing", "Construction", "Health", "Consulting"]

    colist=[
        {
            id:1456,
            company:"Prakash Industries",
            ceo:"Prakash Savalkar"
        },
        {
            id:5456,
            company:"Viraj Electricals",
            ceo:"Vilas Virkar"
        },
        {
            id:3496,
            company:"Gurudatta Dairy",
            ceo:"Nilesh Savalkar"
        },
        {
            id:8459,
            company:"Varad Valet",
            ceo:"Ankush Lambhate"
        }]

        accountlist=[
            {
                id:111,
                Account:"Prakash Industries",
                Rating:"Hot",
                Phone:8983531703,
                Amount:1000
            },
            {
                id:222,
                Account:"Viraj Electricals",
                Rating:"Cold",
                Phone:8983531704,
                Amount:2000
            },
            {
                id:333,
                Account:"Gurudatta Dairy",
                Rating:"Warm",
                Phone:8983531705,
                Amount:3500
            },
            {
                id:444,
                Account:"Varad Valet",
                Rating:"Hot",
                Phone:8983531706,
                Amount:78546
            }]
}