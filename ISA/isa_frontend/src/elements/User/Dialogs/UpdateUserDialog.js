import { useListActions } from "@/context/listActionContext";
import listAction from "@/core/listAction";
import { useForm } from "react-hook-form";
import { useEffect } from "react";
import { Button, Col, Modal, ModalBody, ModalFooter, ModalHeader, Row } from "reactstrap";

export const UpdateUserDialog = ({ isOpen }) => {
    const { state, dispatch } = useListActions();

    const toggle = () => {
        dispatch({ type: listAction.RESET });
    };

    const {
        register,
        handleSubmit,
        formState: { errors },
        setValue
    } = useForm({
        mode: "onSubmit",
        defaultValues: state.row
    });

    // populate form when row changes
    useEffect(() => {
        if (state.row) {
            setValue("user_id", state.row.user_id);
            setValue("firstName", state.row.firstName);
            setValue("lastName", state.row.lastName);
            setValue("email", state.row.email);
            setValue("address", state.row.address);
            setValue("contactNumber", state.row.contactNumber);
        }
    }, [state.row, setValue]);

    // submit handler
    const onSubmit = async (data) => {
        try {
            await fetch("http://localhost:8080/user/update", {
                method: "PUT",
                headers: {
                    "Content-Type": "application/json"
                },
                body: JSON.stringify(data)
            });

            dispatch({
                type: listAction.UPDATE,
            });

            toggle();

        } catch (err) {
            console.error("Update failed:", err);
        }
    };

    return (
        <Modal isOpen={isOpen} toggle={toggle}>
            <ModalHeader toggle={toggle}>
                Update User
            </ModalHeader>

            <form onSubmit={handleSubmit(onSubmit)}>
                <ModalBody>
                    <Row className="mb-3">

                        <Col md={6}>
                            <input
                                className="form-control"
                                placeholder="First Name"
                                {...register("firstName", {
                                    required: "First Name is required",
                                    minLength: 3,
                                    maxLength: 50
                                })}
                            />
                            {errors.firstName && (
                                <span className="text-danger">
                                    {errors.firstName.message}
                                </span>
                            )}
                        </Col>

                        <Col md={6}>
                            <input
                                className="form-control"
                                placeholder="Last Name"
                                {...register("lastName", {
                                    required: "Last Name is required"
                                })}
                            />
                        </Col>

                        <Col md={6}>
                            <input
                                className="form-control"
                                placeholder="Email"
                                {...register("email", {
                                    required: "Email is required"
                                })}
                            />
                            {errors.email && (
                                <span className="text-danger">
                                    {errors.email.message}
                                </span>
                            )}
                        </Col>

                        <Col md={6}>
                            <input
                                className="form-control"
                                placeholder="Contact number"
                                {...register("contactNumber", {
                                    required: "Contact number is required",
                                    minLength: 8,
                                    maxLength: 14,
                                    validate: (value) =>
                                        /^[0-9]+$/.test(value) || "Only numbers allowed"
                                })}
                            />
                            {errors.contactNumber && (
                                <span className="text-danger">
                                    {errors.contactNumber.message}
                                </span>
                            )}
                        </Col>

                    </Row>
                </ModalBody>

                <ModalFooter>
                    <Button color="success" type="submit">
                        Submit
                    </Button>

                    <Button color="secondary" type="button" onClick={toggle}>
                        Cancel
                    </Button>
                </ModalFooter>
            </form>
        </Modal>
    );
};

export default UpdateUserDialog;