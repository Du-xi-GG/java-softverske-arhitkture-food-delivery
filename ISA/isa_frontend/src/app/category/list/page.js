'use client'

import { useEffect } from "react";
import useListData from "@/hooks/useListData";

export default function CategoryList() {
    const { getData, loading, data } = useListData();

    useEffect(() => {
        getData("category/get-list");
    }, []);

    return (
        <>
            <h2>Categories</h2>

            {(
                data?.categories ??
                data?.data ??
                data
            )?.map?.(item => (
                <div key={item.id}>
                    <p>{item.name}</p>
                    <hr />
                </div>
            ))}

            {loading && <p>Loading...</p>}
        </>
    );
}