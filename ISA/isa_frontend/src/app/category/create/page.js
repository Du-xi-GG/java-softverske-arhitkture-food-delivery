'use client'

import {useForm} from "react-hook-form";
import {Button, Col, Row} from "reactstrap";
import {post} from "@/core/httpClient";

export default function CategoryCreate() {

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
                <Col md={12}>
                    <input
                        type="text"
                        className="form-control"
                        placeholder="Category Name"
                        {...register("name", {
                            required: "Category name is required!"
                        })}
                    />

                    {errors.name &&
                        <span className="text-danger">
                            {errors.name.message}
                        </span>
                    }
                </Col>
            </Row>

            <Row>
                <Col md={12}>
                    <Button
                        className="btn btn-primary"
                        type="button"
                        onClick={() => {
                            handleSubmit(async (data) => {
                                await post("/category/create", data)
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