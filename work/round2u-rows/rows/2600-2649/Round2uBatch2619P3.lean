import Round2uBatch2619Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2619G144 : Budget r2619Packed 2619 r2619Den 2304 16 1 := by decide +kernel
private theorem r2619G145 : Budget r2619Packed 2619 r2619Den 2320 16 1 := by decide +kernel
private theorem r2619G146 : Budget r2619Packed 2619 r2619Den 2336 16 1 := by decide +kernel
private theorem r2619G147 : Budget r2619Packed 2619 r2619Den 2352 16 1 := by decide +kernel
private theorem r2619G148 : Budget r2619Packed 2619 r2619Den 2368 16 1 := by decide +kernel
private theorem r2619G149 : Budget r2619Packed 2619 r2619Den 2384 16 19 := by decide +kernel
private theorem r2619G150 : Budget r2619Packed 2619 r2619Den 2400 16 10 := by decide +kernel
private theorem r2619G151 : Budget r2619Packed 2619 r2619Den 2416 16 11 := by decide +kernel
private theorem r2619G152 : Budget r2619Packed 2619 r2619Den 2432 16 10 := by decide +kernel
private theorem r2619G153 : Budget r2619Packed 2619 r2619Den 2448 16 8 := by decide +kernel
private theorem r2619G154 : Budget r2619Packed 2619 r2619Den 2464 16 6 := by decide +kernel
private theorem r2619G155 : Budget r2619Packed 2619 r2619Den 2480 16 6 := by decide +kernel
private theorem r2619G156 : Budget r2619Packed 2619 r2619Den 2496 16 7 := by decide +kernel
private theorem r2619G157 : Budget r2619Packed 2619 r2619Den 2512 16 11 := by decide +kernel
private theorem r2619G158 : Budget r2619Packed 2619 r2619Den 2528 16 22 := by decide +kernel
private theorem r2619G159 : Budget r2619Packed 2619 r2619Den 2544 16 33 := by decide +kernel
private theorem r2619G160 : Budget r2619Packed 2619 r2619Den 2560 16 65 := by decide +kernel
private theorem r2619G161 : Budget r2619Packed 2619 r2619Den 2576 16 67 := by decide +kernel
private theorem r2619G162 : Budget r2619Packed 2619 r2619Den 2592 16 214 := by decide +kernel
private theorem r2619G163 : Budget r2619Packed 2619 r2619Den 2608 16 204 := by decide +kernel
private theorem r2619G164 : Budget r2619Packed 2619 r2619Den 2624 16 29 := by decide +kernel
private theorem r2619G165 : Budget r2619Packed 2619 r2619Den 2640 16 50 := by decide +kernel
private theorem r2619G166 : Budget r2619Packed 2619 r2619Den 2656 16 49 := by decide +kernel
private theorem r2619G167 : Budget r2619Packed 2619 r2619Den 2672 16 53 := by decide +kernel
private theorem r2619G168 : Budget r2619Packed 2619 r2619Den 2688 16 2 := by decide +kernel
private theorem r2619G169 : Budget r2619Packed 2619 r2619Den 2704 4 0 := by decide +kernel
private theorem r2619S2304N32 : Budget r2619Packed 2619 r2619Den 2304 32 2 := @join r2619Packed 2619 r2619Den 2304 16 16 1 1 r2619G144 r2619G145
private theorem r2619S2336N32 : Budget r2619Packed 2619 r2619Den 2336 32 2 := @join r2619Packed 2619 r2619Den 2336 16 16 1 1 r2619G146 r2619G147
private theorem r2619S2368N32 : Budget r2619Packed 2619 r2619Den 2368 32 20 := @join r2619Packed 2619 r2619Den 2368 16 16 1 19 r2619G148 r2619G149
private theorem r2619S2400N32 : Budget r2619Packed 2619 r2619Den 2400 32 21 := @join r2619Packed 2619 r2619Den 2400 16 16 10 11 r2619G150 r2619G151
private theorem r2619S2432N32 : Budget r2619Packed 2619 r2619Den 2432 32 18 := @join r2619Packed 2619 r2619Den 2432 16 16 10 8 r2619G152 r2619G153
private theorem r2619S2464N32 : Budget r2619Packed 2619 r2619Den 2464 32 12 := @join r2619Packed 2619 r2619Den 2464 16 16 6 6 r2619G154 r2619G155
private theorem r2619S2496N32 : Budget r2619Packed 2619 r2619Den 2496 32 18 := @join r2619Packed 2619 r2619Den 2496 16 16 7 11 r2619G156 r2619G157
private theorem r2619S2528N32 : Budget r2619Packed 2619 r2619Den 2528 32 55 := @join r2619Packed 2619 r2619Den 2528 16 16 22 33 r2619G158 r2619G159
private theorem r2619S2560N32 : Budget r2619Packed 2619 r2619Den 2560 32 132 := @join r2619Packed 2619 r2619Den 2560 16 16 65 67 r2619G160 r2619G161
private theorem r2619S2592N32 : Budget r2619Packed 2619 r2619Den 2592 32 418 := @join r2619Packed 2619 r2619Den 2592 16 16 214 204 r2619G162 r2619G163
private theorem r2619S2624N32 : Budget r2619Packed 2619 r2619Den 2624 32 79 := @join r2619Packed 2619 r2619Den 2624 16 16 29 50 r2619G164 r2619G165
private theorem r2619S2656N32 : Budget r2619Packed 2619 r2619Den 2656 32 102 := @join r2619Packed 2619 r2619Den 2656 16 16 49 53 r2619G166 r2619G167
private theorem r2619S2688N20 : Budget r2619Packed 2619 r2619Den 2688 20 2 := @join r2619Packed 2619 r2619Den 2688 16 4 2 0 r2619G168 r2619G169
private theorem r2619S2304N64 : Budget r2619Packed 2619 r2619Den 2304 64 4 := @join r2619Packed 2619 r2619Den 2304 32 32 2 2 r2619S2304N32 r2619S2336N32
private theorem r2619S2368N64 : Budget r2619Packed 2619 r2619Den 2368 64 41 := @join r2619Packed 2619 r2619Den 2368 32 32 20 21 r2619S2368N32 r2619S2400N32
private theorem r2619S2432N64 : Budget r2619Packed 2619 r2619Den 2432 64 30 := @join r2619Packed 2619 r2619Den 2432 32 32 18 12 r2619S2432N32 r2619S2464N32
private theorem r2619S2496N64 : Budget r2619Packed 2619 r2619Den 2496 64 73 := @join r2619Packed 2619 r2619Den 2496 32 32 18 55 r2619S2496N32 r2619S2528N32
private theorem r2619S2560N64 : Budget r2619Packed 2619 r2619Den 2560 64 550 := @join r2619Packed 2619 r2619Den 2560 32 32 132 418 r2619S2560N32 r2619S2592N32
private theorem r2619S2624N64 : Budget r2619Packed 2619 r2619Den 2624 64 181 := @join r2619Packed 2619 r2619Den 2624 32 32 79 102 r2619S2624N32 r2619S2656N32
private theorem r2619S2304N128 : Budget r2619Packed 2619 r2619Den 2304 128 45 := @join r2619Packed 2619 r2619Den 2304 64 64 4 41 r2619S2304N64 r2619S2368N64
private theorem r2619S2432N128 : Budget r2619Packed 2619 r2619Den 2432 128 103 := @join r2619Packed 2619 r2619Den 2432 64 64 30 73 r2619S2432N64 r2619S2496N64
private theorem r2619S2560N128 : Budget r2619Packed 2619 r2619Den 2560 128 731 := @join r2619Packed 2619 r2619Den 2560 64 64 550 181 r2619S2560N64 r2619S2624N64
private theorem r2619S2304N256 : Budget r2619Packed 2619 r2619Den 2304 256 148 := @join r2619Packed 2619 r2619Den 2304 128 128 45 103 r2619S2304N128 r2619S2432N128
private theorem r2619S2560N148 : Budget r2619Packed 2619 r2619Den 2560 148 733 := @join r2619Packed 2619 r2619Den 2560 128 20 731 2 r2619S2560N128 r2619S2688N20
private theorem r2619S2304N404 : Budget r2619Packed 2619 r2619Den 2304 404 881 := @join r2619Packed 2619 r2619Den 2304 256 148 148 733 r2619S2304N256 r2619S2560N148
theorem r2619Part3 : Budget r2619Packed 2619 r2619Den 2304 404 881 := r2619S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
