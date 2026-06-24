'use client'

import { useEffect } from "react";
import useListData from "@/hooks/useListData";

export default function RestaurantList() {
    const { getData, loading, data } = useListData();

    useEffect(() => {
        getData("restaurant/get-list");
    }, []);

    console.log("RESTAURANT RAW DATA:", data);

    return (
        <>
            <h2>Restaurants</h2>

            {(
                data?.restaurants ??
                data?.data ??
                data?.content ??
                data
            )?.map?.(item => (
                <div key={item.id}>
                    <p>{item.restaurantName}</p>
                    <p>{item.restaurantAddress}</p>
                    <p>{item.workingHours}</p>
                    <p>{item.rating}</p>
                    <hr />
                </div>
            ))}

            {loading && <p>Loading...</p>}
        </>
    );
}