import saxonche

query_1 = """
        for $x in /goods/entry 
        where xs:decimal($x/quantity) > 5 and xs:decimal($x/discount) > 10    
        order by xs:decimal($x/discount) descending      
        return $x            
    """

query_2 = """
        for $x in /goods/entry
        where $x/category = "Tablet"
        order by xs:decimal($x/price) ascending      
        return $x     
    """

query_3 = """
        let $max := xs:decimal(max(/goods/entry/discount))
        for $x in /goods/entry
        where xs:decimal($x/discount) = $max
        return $x     
    """

query_4 = """
        /goods/entry[name = "Winovo Thinkpod P16"]/price
    """

query_5 = """
        let $lst :=
            for $cat in ("Desktop", "Laptop", "Tablet")
                let $min := xs:decimal(min(/goods/entry/price))
                for $x in /goods/entry
                where xs:decimal($x/price) = $min
            return $x
        return $lst
    """

proc = saxonche.PySaxonProcessor(license=False)
xquery_processor = proc.new_xquery_processor()

file = proc.parse_xml(xml_file_name="ProductsBySupplier.xml") # Replace with your file
xquery_processor.set_context(xdm_item = file)
xquery_processor.set_query_content(query_5)
result = xquery_processor.run_query_to_string()

print(result) # Print the result?

xquery_processor.clear_properties()