'use client'

import {useForm} from "react-hook-form";
import {Button, Col, Row} from "reactstrap";
import {post} from "@/core/httpClient";

export default function RestaurantCreate() {

    const {
        register,
        handleSubmit,
        formState: {errors}
    } = useForm({
        mode: "onSubmit"
    });

    return (
        <>
            <Row className="mb-3">
                <Col md={6}>
                    <input
                        type="text"
                        className="form-control"
                        placeholder="Restaurant Name"
                        {...register("restaurantName", {
                            required: "Restaurant name is required!"
                        })}
                    />
                    {errors.restaurantName &&
                        <span className="text-danger">
                            {errors.restaurantName.message}
                        </span>
                    }
                </Col>

                <Col md={6}>
                    <input
                        type="text"
                        className="form-control"
                        placeholder="Address"
                        {...register("restaurantAddress", {
                            required: "Address is required!"
                        })}
                    />
                    {errors.restaurantAddress &&
                        <span className="text-danger">
                            {errors.restaurantAddress.message}
                        </span>
                    }
                </Col>
            </Row>

            <Row className="mb-3">
                <Col md={6}>
                    <input
                        type="text"
                        className="form-control"
                        placeholder="Working Hours"
                        {...register("workingHours")}
                    />
                </Col>

                <Col md={6}>
                    <input
                        type="text"
                        className="form-control"
                        placeholder="Rating"
                        {...register("rating")}
                    />
                </Col>
            </Row>

            <Row>
                <Col md={12}>
                    <Button
                        className="btn btn-primary"
                        type="button"
                        onClick={() => {
                            handleSubmit(async (data) => {
                                await post("/restaurant/create", data)
                            })();
                        }}
                    >
                        Submit
                    </Button>
                </Col>
            </Row>
        </>
    );
}