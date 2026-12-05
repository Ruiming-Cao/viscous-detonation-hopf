import Round2uBatch2362Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2362G144 : Budget r2362Packed 2362 r2362Den 2304 16 1 := by decide +kernel
private theorem r2362G145 : Budget r2362Packed 2362 r2362Den 2320 16 2 := by decide +kernel
private theorem r2362G146 : Budget r2362Packed 2362 r2362Den 2336 16 10 := by decide +kernel
private theorem r2362G147 : Budget r2362Packed 2362 r2362Den 2352 16 49 := by decide +kernel
private theorem r2362G148 : Budget r2362Packed 2362 r2362Den 2368 16 39 := by decide +kernel
private theorem r2362G149 : Budget r2362Packed 2362 r2362Den 2384 16 21 := by decide +kernel
private theorem r2362G150 : Budget r2362Packed 2362 r2362Den 2400 16 22 := by decide +kernel
private theorem r2362G151 : Budget r2362Packed 2362 r2362Den 2416 16 18 := by decide +kernel
private theorem r2362G152 : Budget r2362Packed 2362 r2362Den 2432 16 10 := by decide +kernel
private theorem r2362G153 : Budget r2362Packed 2362 r2362Den 2448 16 10 := by decide +kernel
private theorem r2362G154 : Budget r2362Packed 2362 r2362Den 2464 16 6 := by decide +kernel
private theorem r2362G155 : Budget r2362Packed 2362 r2362Den 2480 16 7 := by decide +kernel
private theorem r2362G156 : Budget r2362Packed 2362 r2362Den 2496 16 12 := by decide +kernel
private theorem r2362G157 : Budget r2362Packed 2362 r2362Den 2512 16 23 := by decide +kernel
private theorem r2362G158 : Budget r2362Packed 2362 r2362Den 2528 16 11 := by decide +kernel
private theorem r2362G159 : Budget r2362Packed 2362 r2362Den 2544 16 28 := by decide +kernel
private theorem r2362G160 : Budget r2362Packed 2362 r2362Den 2560 16 25 := by decide +kernel
private theorem r2362G161 : Budget r2362Packed 2362 r2362Den 2576 16 27 := by decide +kernel
private theorem r2362G162 : Budget r2362Packed 2362 r2362Den 2592 16 48 := by decide +kernel
private theorem r2362G163 : Budget r2362Packed 2362 r2362Den 2608 16 46 := by decide +kernel
private theorem r2362G164 : Budget r2362Packed 2362 r2362Den 2624 16 59 := by decide +kernel
private theorem r2362G165 : Budget r2362Packed 2362 r2362Den 2640 16 118 := by decide +kernel
private theorem r2362G166 : Budget r2362Packed 2362 r2362Den 2656 16 80 := by decide +kernel
private theorem r2362G167 : Budget r2362Packed 2362 r2362Den 2672 16 124 := by decide +kernel
private theorem r2362G168 : Budget r2362Packed 2362 r2362Den 2688 16 4 := by decide +kernel
private theorem r2362G169 : Budget r2362Packed 2362 r2362Den 2704 4 0 := by decide +kernel
private theorem r2362S2304N32 : Budget r2362Packed 2362 r2362Den 2304 32 3 := @join r2362Packed 2362 r2362Den 2304 16 16 1 2 r2362G144 r2362G145
private theorem r2362S2336N32 : Budget r2362Packed 2362 r2362Den 2336 32 59 := @join r2362Packed 2362 r2362Den 2336 16 16 10 49 r2362G146 r2362G147
private theorem r2362S2368N32 : Budget r2362Packed 2362 r2362Den 2368 32 60 := @join r2362Packed 2362 r2362Den 2368 16 16 39 21 r2362G148 r2362G149
private theorem r2362S2400N32 : Budget r2362Packed 2362 r2362Den 2400 32 40 := @join r2362Packed 2362 r2362Den 2400 16 16 22 18 r2362G150 r2362G151
private theorem r2362S2432N32 : Budget r2362Packed 2362 r2362Den 2432 32 20 := @join r2362Packed 2362 r2362Den 2432 16 16 10 10 r2362G152 r2362G153
private theorem r2362S2464N32 : Budget r2362Packed 2362 r2362Den 2464 32 13 := @join r2362Packed 2362 r2362Den 2464 16 16 6 7 r2362G154 r2362G155
private theorem r2362S2496N32 : Budget r2362Packed 2362 r2362Den 2496 32 35 := @join r2362Packed 2362 r2362Den 2496 16 16 12 23 r2362G156 r2362G157
private theorem r2362S2528N32 : Budget r2362Packed 2362 r2362Den 2528 32 39 := @join r2362Packed 2362 r2362Den 2528 16 16 11 28 r2362G158 r2362G159
private theorem r2362S2560N32 : Budget r2362Packed 2362 r2362Den 2560 32 52 := @join r2362Packed 2362 r2362Den 2560 16 16 25 27 r2362G160 r2362G161
private theorem r2362S2592N32 : Budget r2362Packed 2362 r2362Den 2592 32 94 := @join r2362Packed 2362 r2362Den 2592 16 16 48 46 r2362G162 r2362G163
private theorem r2362S2624N32 : Budget r2362Packed 2362 r2362Den 2624 32 177 := @join r2362Packed 2362 r2362Den 2624 16 16 59 118 r2362G164 r2362G165
private theorem r2362S2656N32 : Budget r2362Packed 2362 r2362Den 2656 32 204 := @join r2362Packed 2362 r2362Den 2656 16 16 80 124 r2362G166 r2362G167
private theorem r2362S2688N20 : Budget r2362Packed 2362 r2362Den 2688 20 4 := @join r2362Packed 2362 r2362Den 2688 16 4 4 0 r2362G168 r2362G169
private theorem r2362S2304N64 : Budget r2362Packed 2362 r2362Den 2304 64 62 := @join r2362Packed 2362 r2362Den 2304 32 32 3 59 r2362S2304N32 r2362S2336N32
private theorem r2362S2368N64 : Budget r2362Packed 2362 r2362Den 2368 64 100 := @join r2362Packed 2362 r2362Den 2368 32 32 60 40 r2362S2368N32 r2362S2400N32
private theorem r2362S2432N64 : Budget r2362Packed 2362 r2362Den 2432 64 33 := @join r2362Packed 2362 r2362Den 2432 32 32 20 13 r2362S2432N32 r2362S2464N32
private theorem r2362S2496N64 : Budget r2362Packed 2362 r2362Den 2496 64 74 := @join r2362Packed 2362 r2362Den 2496 32 32 35 39 r2362S2496N32 r2362S2528N32
private theorem r2362S2560N64 : Budget r2362Packed 2362 r2362Den 2560 64 146 := @join r2362Packed 2362 r2362Den 2560 32 32 52 94 r2362S2560N32 r2362S2592N32
private theorem r2362S2624N64 : Budget r2362Packed 2362 r2362Den 2624 64 381 := @join r2362Packed 2362 r2362Den 2624 32 32 177 204 r2362S2624N32 r2362S2656N32
private theorem r2362S2304N128 : Budget r2362Packed 2362 r2362Den 2304 128 162 := @join r2362Packed 2362 r2362Den 2304 64 64 62 100 r2362S2304N64 r2362S2368N64
private theorem r2362S2432N128 : Budget r2362Packed 2362 r2362Den 2432 128 107 := @join r2362Packed 2362 r2362Den 2432 64 64 33 74 r2362S2432N64 r2362S2496N64
private theorem r2362S2560N128 : Budget r2362Packed 2362 r2362Den 2560 128 527 := @join r2362Packed 2362 r2362Den 2560 64 64 146 381 r2362S2560N64 r2362S2624N64
private theorem r2362S2304N256 : Budget r2362Packed 2362 r2362Den 2304 256 269 := @join r2362Packed 2362 r2362Den 2304 128 128 162 107 r2362S2304N128 r2362S2432N128
private theorem r2362S2560N148 : Budget r2362Packed 2362 r2362Den 2560 148 531 := @join r2362Packed 2362 r2362Den 2560 128 20 527 4 r2362S2560N128 r2362S2688N20
private theorem r2362S2304N404 : Budget r2362Packed 2362 r2362Den 2304 404 800 := @join r2362Packed 2362 r2362Den 2304 256 148 269 531 r2362S2304N256 r2362S2560N148
theorem r2362Part3 : Budget r2362Packed 2362 r2362Den 2304 404 800 := r2362S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
