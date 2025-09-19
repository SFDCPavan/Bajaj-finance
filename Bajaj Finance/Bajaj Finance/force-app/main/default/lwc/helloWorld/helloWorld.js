// import { LightningElement } from 'lwc';

// export default class HelloWorld extends LightningElement {

//         greeting = 'World';

//         changeHandler(event) {
//         this.greeting = event.target.value;
//         }
// }
//1. Simple Hello World Component
//-----------------------------------------------------------------
// import { LightningElement, track } from 'lwc';

// export default class HelloWorld extends LightningElement {
//     @track name = 'World';

//     handleChange(event) {
//         this.name = event.target.value;
//     }
// }
//2. Displaying a List
//-----------------------------------------------------
// import { LightningElement, track } from 'lwc';

// export default class HelloWorld extends LightningElement {
//     @track items = [
//         { id: 1, name: 'Apple' },
//         { id: 2, name: 'Banana' },
//         { id: 3, name: 'Cherry' }
//     ];
// }

//-----------------------------------------------------
//  3. Handling Events

// import { LightningElement, track } from 'lwc';

// export default class HelloWorld extends LightningElement {
//     @track message = '';

//     handleClick() {
//         this.message = 'Button clicked!';
//     }
//     handleClear(){
//         this.message = '';
//     }
// }

//-----------------------------------------------------


// import { LightningElement, track } from 'lwc';

// export default class HelloWorld extends LightningElement {
//     @track selectedItem;

//     handleItemSelected(event) {
//         this.selectedItem = event.detail;
//     }
// }


// import { LightningElement, api } from 'lwc';

// export default class HelloWorld extends LightningElement {
//     @api recordId;
// }

import { LightningElement, track } from 'lwc';

export default class HelloWorld extends LightningElement {
    @track tasks = [];
    @track filteredTasks = [];
    filterStatus = 'All';

    handleAddTask(event) {
        const newTask = event.detail;
        this.tasks = [...this.tasks, newTask];
        this.filterTasks();
    }

    handleEditTask(event) {
        const updatedTask = event.detail;
        this.tasks = this.tasks.map(task => task.id === updatedTask.id ? updatedTask : task);
        this.filterTasks();
    }

    handleDeleteTask(event) {
        const taskId = event.detail;
        this.tasks = this.tasks.filter(task => task.id !== taskId);
        this.filterTasks();
    }

    handleFilterChange(event) {
        this.filterStatus = event.detail;
        this.filterTasks();
    }

    filterTasks() {
        if (this.filterStatus === 'All') {
            this.filteredTasks = this.tasks;
        } else {
            this.filteredTasks = this.tasks.filter(task => task.status === this.filterStatus);
        }
    }
}