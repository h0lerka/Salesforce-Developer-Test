import { LightningElement, wire } from 'lwc';
import getTasks from '@salesforce/apex/TaskController.getTasks';
import markDone from '@salesforce/apex/TaskController.markDone';
import { refreshApex } from '@salesforce/apex';

export default class TaskList extends LightningElement {

    tasks;
    wiredResult;

    @wire(getTasks)
    wiredTasks(result) {
        this.wiredResult = result;

        if (result.data) {
            this.tasks = result.data;
        } else if (result.error) {
            console.error(result.error);
        }

    }

    handleDone(event) {
        const taskId = event.target.dataset.id;

        markDone({ taskId })
            .then(() => {
                return refreshApex(this.wiredResult);
            })
            .catch(error => {
                console.error(error);
            });
    }
}