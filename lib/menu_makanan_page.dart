import 'package:flutter/material.dart';

class MenuMakananPage extends StatelessWidget {
  const MenuMakananPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade300,

      body: Center(
        child: Container(
          width: 310,
          height: 690,

          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(
              color: Colors.black,
              width: 8,
            ),
            borderRadius: BorderRadius.circular(45),
            boxShadow: const [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 15,
              ),
            ],
          ),

          child: ClipRRect(
            borderRadius: BorderRadius.circular(38),

            child: Column(
              children: [

                // HEADER
                Container(
                  width: double.infinity,
                  height: 200,

                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      colors: [
                        Color(0xFF00897B),
                        Color(0xFF4FC3F7),
                      ],
                    ),

                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(45),
                      bottomRight: Radius.circular(45),
                    ),
                  ),

                  child: Column(
                    children: [

                      const SizedBox(height: 12),

                      // NOTCH
                      Container(
                        width: 90,
                        height: 28,

                        decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius:
                              BorderRadius.circular(20),
                        ),
                      ),

                      const SizedBox(height: 20),

                      CircleAvatar(
                        radius: 32,
                        backgroundColor: Colors.white24,

                        child: const Icon(
                          Icons.restaurant,
                          color: Colors.white,
                          size: 34,
                        ),
                      ),

                      const SizedBox(height: 12),

                      const Text(
                        "Menu Makanan",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

                // ISI MENU
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(15),

                    child: Column(
                      children: [

                        menuCard(
                          "🍛 Makan Siang",
                          [
                            "Nasi Putih (200 Kal)",
                            "Ayam Goreng (320 Kal)",
                            "Sayur Sop (80 Kal)",
                            "Tahu Goreng (95 Kal)",
                            "Air Mineral (0 Kal)",
                          ],
                        ),

                        const SizedBox(height: 15),

                        menuCard(
                          "🍪 Cemilan",
                          [
                            "Roti Coklat (180 Kal)",
                            "Buah Potong (70 Kal)",
                            "Snack Mini (150 Kal)",
                          ],
                        ),

                        const SizedBox(height: 15),

                        menuCard(
                          "🌙 Makan Malam",
                          [
                            "Nasi Putih (200 Kal)",
                            "Telur Dadar (150 Kal)",
                            "Tempe Goreng (120 Kal)",
                            "Tumis Sayur (90 Kal)",
                            "Air Mineral (0 Kal)",
                          ],
                        ),

                        const SizedBox(height: 20),

                        SizedBox(
                          width: double.infinity,
                          height: 50,

                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  const Color(
                                      0xFF00897B),

                              shape:
                                  RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(
                                        15),
                              ),
                            ),

                            onPressed: () {},

                            child: const Text(
                              "Tutup",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight:
                                    FontWeight.bold,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 15),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget menuCard(
    String title,
    List<String> items,
  ) {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(15),

      decoration: BoxDecoration(
        color: Colors.grey.shade100,

        borderRadius:
            BorderRadius.circular(18),

        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [

          Text(
            title,

            style: const TextStyle(
              fontSize: 18,
              color: Colors.teal,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          ...items.map(
            (e) => Padding(
              padding:
                  const EdgeInsets.only(
                bottom: 8,
              ),

              child: Text(
                "• $e",

                style: const TextStyle(
                  fontSize: 15,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}