import { mount } from '@vue/test-utils';
import { describe, it, expect, vi } from 'vitest';
import BrandList from './BrandList.vue';
import { router } from '@inertiajs/vue3';

// Mock Inertia and Toast dependencies
vi.mock('@inertiajs/vue3', () => ({
    router: {
        delete: vi.fn(),
    },
    Link: {
        template: '<a><slot /></a>',
    },
    usePage: () => ({
        props: { flash: {} }
    }),
}));

vi.mock('vue-toastification', () => ({
    useToast: () => ({
        success: vi.fn(),
        error: vi.fn(),
    }),
}));

describe('BrandList.vue', () => {
    const brands = [
        { id: 101, name: 'Nike', image: '/nike.jpg' },
        { id: 102, name: 'Adidas', image: '/adidas.jpg' },
    ];

    it('triggers a confirmation dialog and calls router.delete when confirmed', async () => {
        // Spy on window.confirm
        const confirmSpy = vi.spyOn(window, 'confirm').mockReturnValue(true);
        
        const wrapper = mount(BrandList, {
            props: { brands }
        });

        // Find the delete button for the first brand
        const deleteButton = wrapper.findAll('button').find(b => b.text() === 'Delete');
        await deleteButton.trigger('click');

        expect(confirmSpy).toHaveBeenCalledWith("Are you sure, you want to delete this ?");
        expect(router.delete).toHaveBeenCalledWith('/brands/101', expect.any(Object));
    });

    it('does not call router.delete if confirmation is cancelled', async () => {
        vi.spyOn(window, 'confirm').mockReturnValue(false);
        
        const wrapper = mount(BrandList, {
            props: { brands }
        });

        const deleteButton = wrapper.findAll('button').find(b => b.text() === 'Delete');
        await deleteButton.trigger('click');

        expect(router.delete).not.toHaveBeenCalled();
    });
});