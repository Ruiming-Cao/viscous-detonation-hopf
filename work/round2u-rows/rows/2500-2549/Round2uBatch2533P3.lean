import Round2uBatch2533Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2533G144 : Budget r2533Packed 2533 r2533Den 2304 16 1 := by decide +kernel
private theorem r2533G145 : Budget r2533Packed 2533 r2533Den 2320 16 1 := by decide +kernel
private theorem r2533G146 : Budget r2533Packed 2533 r2533Den 2336 16 1 := by decide +kernel
private theorem r2533G147 : Budget r2533Packed 2533 r2533Den 2352 16 1 := by decide +kernel
private theorem r2533G148 : Budget r2533Packed 2533 r2533Den 2368 16 2 := by decide +kernel
private theorem r2533G149 : Budget r2533Packed 2533 r2533Den 2384 16 90 := by decide +kernel
private theorem r2533G150 : Budget r2533Packed 2533 r2533Den 2400 16 151 := by decide +kernel
private theorem r2533G151 : Budget r2533Packed 2533 r2533Den 2416 16 91 := by decide +kernel
private theorem r2533G152 : Budget r2533Packed 2533 r2533Den 2432 16 110 := by decide +kernel
private theorem r2533G153 : Budget r2533Packed 2533 r2533Den 2448 16 80 := by decide +kernel
private theorem r2533G154 : Budget r2533Packed 2533 r2533Den 2464 16 34 := by decide +kernel
private theorem r2533G155 : Budget r2533Packed 2533 r2533Den 2480 16 57 := by decide +kernel
private theorem r2533G156 : Budget r2533Packed 2533 r2533Den 2496 16 65 := by decide +kernel
private theorem r2533G157 : Budget r2533Packed 2533 r2533Den 2512 16 71 := by decide +kernel
private theorem r2533G158 : Budget r2533Packed 2533 r2533Den 2528 16 53 := by decide +kernel
private theorem r2533G159 : Budget r2533Packed 2533 r2533Den 2544 16 103 := by decide +kernel
private theorem r2533G160 : Budget r2533Packed 2533 r2533Den 2560 16 127 := by decide +kernel
private theorem r2533G161 : Budget r2533Packed 2533 r2533Den 2576 16 140 := by decide +kernel
private theorem r2533G162 : Budget r2533Packed 2533 r2533Den 2592 16 257 := by decide +kernel
private theorem r2533G163 : Budget r2533Packed 2533 r2533Den 2608 16 201 := by decide +kernel
private theorem r2533G164 : Budget r2533Packed 2533 r2533Den 2624 16 501 := by decide +kernel
private theorem r2533G165 : Budget r2533Packed 2533 r2533Den 2640 16 551 := by decide +kernel
private theorem r2533G166 : Budget r2533Packed 2533 r2533Den 2656 16 490 := by decide +kernel
private theorem r2533G167 : Budget r2533Packed 2533 r2533Den 2672 16 343 := by decide +kernel
private theorem r2533G168 : Budget r2533Packed 2533 r2533Den 2688 16 14 := by decide +kernel
private theorem r2533G169 : Budget r2533Packed 2533 r2533Den 2704 4 0 := by decide +kernel
private theorem r2533S2304N32 : Budget r2533Packed 2533 r2533Den 2304 32 2 := @join r2533Packed 2533 r2533Den 2304 16 16 1 1 r2533G144 r2533G145
private theorem r2533S2336N32 : Budget r2533Packed 2533 r2533Den 2336 32 2 := @join r2533Packed 2533 r2533Den 2336 16 16 1 1 r2533G146 r2533G147
private theorem r2533S2368N32 : Budget r2533Packed 2533 r2533Den 2368 32 92 := @join r2533Packed 2533 r2533Den 2368 16 16 2 90 r2533G148 r2533G149
private theorem r2533S2400N32 : Budget r2533Packed 2533 r2533Den 2400 32 242 := @join r2533Packed 2533 r2533Den 2400 16 16 151 91 r2533G150 r2533G151
private theorem r2533S2432N32 : Budget r2533Packed 2533 r2533Den 2432 32 190 := @join r2533Packed 2533 r2533Den 2432 16 16 110 80 r2533G152 r2533G153
private theorem r2533S2464N32 : Budget r2533Packed 2533 r2533Den 2464 32 91 := @join r2533Packed 2533 r2533Den 2464 16 16 34 57 r2533G154 r2533G155
private theorem r2533S2496N32 : Budget r2533Packed 2533 r2533Den 2496 32 136 := @join r2533Packed 2533 r2533Den 2496 16 16 65 71 r2533G156 r2533G157
private theorem r2533S2528N32 : Budget r2533Packed 2533 r2533Den 2528 32 156 := @join r2533Packed 2533 r2533Den 2528 16 16 53 103 r2533G158 r2533G159
private theorem r2533S2560N32 : Budget r2533Packed 2533 r2533Den 2560 32 267 := @join r2533Packed 2533 r2533Den 2560 16 16 127 140 r2533G160 r2533G161
private theorem r2533S2592N32 : Budget r2533Packed 2533 r2533Den 2592 32 458 := @join r2533Packed 2533 r2533Den 2592 16 16 257 201 r2533G162 r2533G163
private theorem r2533S2624N32 : Budget r2533Packed 2533 r2533Den 2624 32 1052 := @join r2533Packed 2533 r2533Den 2624 16 16 501 551 r2533G164 r2533G165
private theorem r2533S2656N32 : Budget r2533Packed 2533 r2533Den 2656 32 833 := @join r2533Packed 2533 r2533Den 2656 16 16 490 343 r2533G166 r2533G167
private theorem r2533S2688N20 : Budget r2533Packed 2533 r2533Den 2688 20 14 := @join r2533Packed 2533 r2533Den 2688 16 4 14 0 r2533G168 r2533G169
private theorem r2533S2304N64 : Budget r2533Packed 2533 r2533Den 2304 64 4 := @join r2533Packed 2533 r2533Den 2304 32 32 2 2 r2533S2304N32 r2533S2336N32
private theorem r2533S2368N64 : Budget r2533Packed 2533 r2533Den 2368 64 334 := @join r2533Packed 2533 r2533Den 2368 32 32 92 242 r2533S2368N32 r2533S2400N32
private theorem r2533S2432N64 : Budget r2533Packed 2533 r2533Den 2432 64 281 := @join r2533Packed 2533 r2533Den 2432 32 32 190 91 r2533S2432N32 r2533S2464N32
private theorem r2533S2496N64 : Budget r2533Packed 2533 r2533Den 2496 64 292 := @join r2533Packed 2533 r2533Den 2496 32 32 136 156 r2533S2496N32 r2533S2528N32
private theorem r2533S2560N64 : Budget r2533Packed 2533 r2533Den 2560 64 725 := @join r2533Packed 2533 r2533Den 2560 32 32 267 458 r2533S2560N32 r2533S2592N32
private theorem r2533S2624N64 : Budget r2533Packed 2533 r2533Den 2624 64 1885 := @join r2533Packed 2533 r2533Den 2624 32 32 1052 833 r2533S2624N32 r2533S2656N32
private theorem r2533S2304N128 : Budget r2533Packed 2533 r2533Den 2304 128 338 := @join r2533Packed 2533 r2533Den 2304 64 64 4 334 r2533S2304N64 r2533S2368N64
private theorem r2533S2432N128 : Budget r2533Packed 2533 r2533Den 2432 128 573 := @join r2533Packed 2533 r2533Den 2432 64 64 281 292 r2533S2432N64 r2533S2496N64
private theorem r2533S2560N128 : Budget r2533Packed 2533 r2533Den 2560 128 2610 := @join r2533Packed 2533 r2533Den 2560 64 64 725 1885 r2533S2560N64 r2533S2624N64
private theorem r2533S2304N256 : Budget r2533Packed 2533 r2533Den 2304 256 911 := @join r2533Packed 2533 r2533Den 2304 128 128 338 573 r2533S2304N128 r2533S2432N128
private theorem r2533S2560N148 : Budget r2533Packed 2533 r2533Den 2560 148 2624 := @join r2533Packed 2533 r2533Den 2560 128 20 2610 14 r2533S2560N128 r2533S2688N20
private theorem r2533S2304N404 : Budget r2533Packed 2533 r2533Den 2304 404 3535 := @join r2533Packed 2533 r2533Den 2304 256 148 911 2624 r2533S2304N256 r2533S2560N148
theorem r2533Part3 : Budget r2533Packed 2533 r2533Den 2304 404 3535 := r2533S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
