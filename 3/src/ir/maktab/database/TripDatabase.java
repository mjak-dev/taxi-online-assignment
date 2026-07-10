package ir.maktab.database;

import ir.maktab.Person.One_Driver;
import ir.maktab.enums.*;
import ir.maktab.move.Trip;

import java.util.Date;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.text.ParseException;
import java.text.SimpleDateFormat;

public class TripDatabase extends DataBaseAccess {

    public TripDatabase() throws ClassNotFoundException, SQLException {
        super();
    }

    public double minSpaceToDriver(int latitude, int longitude) {
        if (getConnection() != null) {
            Statement statement = null;
            try {
                statement = getConnection().createStatement();
                String query = String.format("select min(sqrt(pow(latitude-'%s',2)+pow(longitude-'%s',2)*1.0)) " +
                        "as minSpace from taxi_online.driver where driver.driver_status='WAITING';\n", latitude, longitude);
                ResultSet resultSet = statement.executeQuery(query);
                resultSet.next();
                return resultSet.getBigDecimal("minSpace").doubleValue();
            } catch (SQLException e) {
                e.printStackTrace();
            }

        }
        return -1;
    }

    public One_Driver getNearDriver(int latitude, int longitude) {
        One_Driver driver = null;

        double nearDriver = minSpaceToDriver(latitude, longitude);
        String query = String.format("select * from driver where sqrt((pow(latitude-'%s',2)" +
                "+pow(longitude-'%s',2)*1.0))='%s'", latitude, longitude, nearDriver);
        try {
            //executing query
            Statement statement=getConnection().createStatement();
            ResultSet resultSet=statement.executeQuery(query);

            resultSet.next();
            //getting data from database
            int id = resultSet.getInt("driver_id");
            String first_name = resultSet.getString("first_name");
            String last_name = resultSet.getString("last_name");
            String national_code = resultSet.getString("national_code");
            Gender driver_gender = resultSet.getString("driver_gender").equals(Gender.male.toString()) ? Gender.male:Gender.female;
            String driver_birthdate = resultSet.getString("driver_birthdate");
            Date birthDate = new SimpleDateFormat("yyyy-MM-dd").parse(driver_birthdate);
            String phone_number = resultSet.getString("phone_number");
            int driver_balance = resultSet.getInt("driver_balance");
            int auto_id = resultSet.getInt("auto_id");
            DriverStatus driver_status = resultSet.getString("driver_status").equals(DriverStatus.DOING.toString()) ? DriverStatus.DOING:DriverStatus.WAITING;
            int latitude_1 = resultSet.getInt("latitude");
            int longitude_1 = resultSet.getInt("longitude");

            //initializing driver variable
            driver = new One_Driver(id,first_name,last_name,national_code,driver_gender,birthDate,phone_number,driver_balance,driver_status,latitude_1,longitude_1);

        } catch (SQLException e) {
            e.printStackTrace();
            System.out.println("error while connecting to server ...");
        } catch (ParseException e) {
            e.printStackTrace();
            System.out.println("error while parsing date ... ");
        }

        return driver;
    }

    public int addTrip(Trip trip){

        String query = String.format("INSERT INTO `taxi_online`.`trip`" +
                        "(`latitude_origin`," +
                        "`longitude_origin`," +
                        "`latitude_destination`," +
                        "`longitude_destination`," +
                        "`Payment_status`," +
                        "`travel_status`," +
                        "`passenger_id`," +
                        "`driver_id`," +
                        "`travel_cost`)" +
                        "VALUES" +
                        "('%s','%s','%s','%s','%s','%s','%s','%s','%s');",
                trip.getLocations().getLatitudeOrigin()+"",trip.getLocations().getLongitudeOrigin()+"",trip.getLocations().getLatitudeDestination()+"",
                trip.getLocations().getLongitudeDestination()+"",trip.getPaymentStatus()+"",trip.getTraver_status()+"",trip.getPassengerId()+"",trip.getDriverId()+"",
                trip.getTravelCost());

        try {
            Statement statement = getConnection().createStatement();
            return statement.executeUpdate(query);

        } catch (SQLException e) {
            e.printStackTrace();
            System.out.println("you have an error ....");
        }

        return -1;
    }

    public void getTrip() {

    }

    public PaymentStatus getPaymentStatus(int driverId) {
        String query = "select Payment_status from taxi_online.trip where driver_id = '"+driverId+"';";
        PaymentStatus paymentStatus = null;

        try {
            Statement statement = getConnection().createStatement();
            ResultSet resultSet = statement.executeQuery(query);
            resultSet.next();

            paymentStatus = resultSet.getString("Payment_status").equals(PaymentStatus.CASH.toString()) ? PaymentStatus.CASH:PaymentStatus.ACCOUNTBALANCE;

        } catch (SQLException e) {
            e.printStackTrace();
            System.out.println("error while connecting to database ...");
        }

        return paymentStatus;
    }

    public int getTripLatitude(int driverId) {
        int latitude = -1;

        String query = "SELECT latitude_destination FROM taxi_online.trip where driver_id = '"+driverId+"' AND travel_status = 'DOING';";

        try {
            Statement statement = getConnection().createStatement();
            ResultSet resultSet = statement.executeQuery(query);
            resultSet.next();

            latitude = resultSet.getInt("latitude_destination");

        } catch (SQLException e) {
            e.printStackTrace();
            System.out.println("error while connecting to database ...");
        }

        return latitude;
    }

    public int getTripLongitude(int driverId) {
        int longitude = -1;

        String query = "SELECT longitude_destination FROM taxi_online.trip where driver_id = '"+driverId+"' AND travel_status = 'DOING';";

        try {
            Statement statement = getConnection().createStatement();
            ResultSet resultSet = statement.executeQuery(query);
            resultSet.next();

            longitude = resultSet.getInt("longitude_destination");

        } catch (SQLException e) {
            e.printStackTrace();
            System.out.println("error while connecting to database ...");
        }

        return longitude;
    }

    public int getTripPriceValue(int driverId) {
        int travelCost = -1;

        String query = "select travel_cost from taxi_online.trip where driver_id = '"+driverId+"' AND travel_status = 'DOING';";

        try {
            Statement statement = getConnection().createStatement();
            ResultSet resultSet = statement.executeQuery(query);

            resultSet.next();
            travelCost = resultSet.getInt("travel_cost");

        } catch (SQLException e) {
            e.printStackTrace();
            System.out.println("error while connecting to database ...");
        }

        return travelCost;
    }

    public int getPassengerId(int driverId) {
        int passengerId = -1;
        String query = "SELECT passenger_id FROM taxi_online.trip where driver_id = '"+driverId+"' AND travel_status = 'DOING';";

        try {
            Statement statement = getConnection().createStatement();
            ResultSet resultSet = statement.executeQuery(query);

            resultSet.next();
            passengerId = resultSet.getInt("passenger_id");

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return passengerId;
    }

    public CostPay getCostPay(int driverId) {
        CostPay costPay = null;
        String  query = "select costPay from taxi_online.trip where driver_id = '%s' ;" ;
        query         = String.format(query,driverId);

        try {
            Statement statement = getConnection().createStatement();
            ResultSet resultSet = statement.executeQuery(query);

            resultSet.next();
            costPay = resultSet.getString("costPay").equals(CostPay.YES.toString()) ? CostPay.YES:CostPay.NO;


        } catch (SQLException e) {
            e.printStackTrace();
        }

        return costPay;
    }

    public void setCostPay(CostPay costPay, int driverId) {
        String  query = "UPDATE taxi_online.trip SET costPay='%s' where driver_id = '%s' ;" ;
        query         = String.format(query,costPay,driverId);

        try {
            Statement statement = getConnection().createStatement();
            statement.executeUpdate(query);

        } catch (SQLException e) {
            e.printStackTrace();
        }

    }

    public void setTripStatus(Traver_Status traver_status, int driverId) {
        String query = "update taxi_online.trip set travel_status='%s' where driver_id='%s';";
        query        = String.format(query,traver_status.toString(),driverId);

        try {
            Statement statement = getConnection().createStatement();
            statement.executeUpdate(query);
        } catch (SQLException e) {
            e.printStackTrace();
        }

    }

}
