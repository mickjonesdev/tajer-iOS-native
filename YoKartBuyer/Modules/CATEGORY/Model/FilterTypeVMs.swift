import Foundation

class BrandCellVM {
    
    var id: String?
    var name: String?
    var isSeleted: Bool?
    var brandImg :String?
    var model: BrandsModel?
    
    init(model: BrandsModel) {
        self.model = model
        self.id = model.brand_id
        self.name = model.brand_name
        self.isSeleted = model.isSeletedBrand
        self.brandImg = model.brand_image
    }
}

class CategoryCellVM {
    
    var id: String?
    var name: String?
    var isSeleted: Bool?
    var child :[CategoryModel]?
    var model: CategoryModel?
    
    init(model: CategoryModel) {
        self.model = model
        self.id = model.prodcat_id
        self.name = model.prodcat_name
        self.isSeleted = model.isSeletedItem
        self.child = model.children
    }
}




class OptionsCellVM {
    
    var id: String?
    var color: String?
    var name: String?
    var model: Values?
    
    init(model: Values) {
        self.model = model
        self.id = model.option_id
        self.name = model.optionvalue_name
        self.color = model.optionvalue_color_code
    }
}

class SortByCellVm {
    var title: String?
    var value :String?
    var isSeleted: Bool?
    var model: ConditionsArr?
    
    init(model: ConditionsArr) {
        self.model = model
        self.title = model.title
        self.value = model.value
        self.isSeleted = model.isSeleted
    }
}


class ConditionCellVM {
    
    var title: String?
    var value :String?
    var isSeleted: Bool?
    var model: ConditionsArr?
    
    init(model: ConditionsArr) {
        self.model = model
        self.title = model.title
        self.value = model.value
        self.isSeleted = model.isSeleted
    }
}
