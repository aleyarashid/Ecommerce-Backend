import { mount } from '@vue/test-utils';
import { describe, it, expect } from 'vitest';
import TableComponent from './TableComponent.vue';

describe('TableComponent.vue', () => {
    const columns = [
        { key: 'id', label: 'ID', searchable: false, sortable: true },
        { key: 'name', label: 'Name', searchable: true, sortable: true },
    ];

    const data = [
        { id: 1, name: 'Apple' },
        { id: 2, name: 'Samsung' },
        { id: 3, name: 'Google' },
        { id: 4, name: 'Sony' },
        { id: 5, name: 'LG' },
        { id: 6, name: 'Xiaomi' },
    ];

    it('renders the correct number of rows based on pageSize', () => {
        const wrapper = mount(TableComponent, {
            props: { data, columns, pageSize: 3 }
        });
        const rows = wrapper.findAll('tbody tr');
        expect(rows).toHaveLength(3);
        expect(wrapper.text()).toContain('Showing 1 - 3 of 6 results');
    });

    it('filters data based on the search query', async () => {
        const wrapper = mount(TableComponent, {
            props: { data, columns, pageSize: 5 }
        });
        const input = wrapper.find('input[type="text"]');
        
        await input.setValue('apple');
        
        const rows = wrapper.findAll('tbody tr');
        expect(rows).toHaveLength(1);
        expect(rows[0].text()).toContain('Apple');
    });

    it('sorts data when a sortable column header is clicked', async () => {
        const wrapper = mount(TableComponent, {
            props: { data, columns, pageSize: 5 }
        });
        
        const nameHeader = wrapper.findAll('th').find(th => th.text().includes('Name'));
        
        // First click: Sort Ascending
        await nameHeader.trigger('click');
        expect(wrapper.findAll('tbody tr')[0].text()).toContain('Apple');

        // Second click: Sort Descending
        await nameHeader.trigger('click');
        expect(wrapper.findAll('tbody tr')[0].text()).toContain('Sony'); // 'Sony' is the last alphabetically in top 5
    });

    it('navigates through pages via pagination buttons', async () => {
        const wrapper = mount(TableComponent, {
            props: { data, columns, pageSize: 5 }
        });

        const nextButton = wrapper.find('button:last-child'); // Next button
        await nextButton.trigger('click');

        expect(wrapper.text()).toContain('Showing 6 - 6 of 6 results');
        expect(wrapper.findAll('tbody tr')).toHaveLength(1);
        expect(wrapper.findAll('tbody tr')[0].text()).toContain('Xiaomi');
    });

    it('renders custom content using slots', () => {
        const columnsWithSlot = [
            { key: 'name', label: 'Name', slot: 'name-slot' }
        ];
        
        const wrapper = mount(TableComponent, {
            props: { 
                data: [{ id: 1, name: 'Test Brand' }], 
                columns: columnsWithSlot 
            },
            slots: {
                'name-slot': `
                    <template #name-slot="{ row }">
                        <span class="custom-class">{{ row.name }}</span>
                    </template>
                `
            }
        });

        expect(wrapper.find('.custom-class').exists()).toBe(true);
        expect(wrapper.find('.custom-class').text()).toBe('Test Brand');
    });
});