import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:movie/features/auth/domain/entities/user_entity.dart';
class UserModel extends UserEntity {
UserModel({
required super.uid,
required super.email,
required super.name,
required super.phone,

});

factory UserModel.fromFirestore(DocumentSnapshot doc){
final  data=doc.data() as Map<String,dynamic>;
return UserModel(
    uid: doc.id,
    email: data["email"]??'',
    name: data["name"]??'',
    phone: data["phone"]??''
);
}

Map<String, dynamic> toFirestore() => {
  'email': email,
  'name': name,
  'phone': phone,

};


}

