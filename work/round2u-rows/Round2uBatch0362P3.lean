import Round2uBatch0362Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0362G144 : Budget r0362Packed 362 r0362Den 2304 16 2 := by decide +kernel
private theorem r0362G145 : Budget r0362Packed 362 r0362Den 2320 16 2 := by decide +kernel
private theorem r0362G146 : Budget r0362Packed 362 r0362Den 2336 16 1 := by decide +kernel
private theorem r0362G147 : Budget r0362Packed 362 r0362Den 2352 16 1 := by decide +kernel
private theorem r0362G148 : Budget r0362Packed 362 r0362Den 2368 16 1 := by decide +kernel
private theorem r0362G149 : Budget r0362Packed 362 r0362Den 2384 16 1 := by decide +kernel
private theorem r0362G150 : Budget r0362Packed 362 r0362Den 2400 16 1 := by decide +kernel
private theorem r0362G151 : Budget r0362Packed 362 r0362Den 2416 16 1 := by decide +kernel
private theorem r0362G152 : Budget r0362Packed 362 r0362Den 2432 16 1 := by decide +kernel
private theorem r0362G153 : Budget r0362Packed 362 r0362Den 2448 16 1 := by decide +kernel
private theorem r0362G154 : Budget r0362Packed 362 r0362Den 2464 16 1 := by decide +kernel
private theorem r0362G155 : Budget r0362Packed 362 r0362Den 2480 16 1 := by decide +kernel
private theorem r0362G156 : Budget r0362Packed 362 r0362Den 2496 16 1 := by decide +kernel
private theorem r0362G157 : Budget r0362Packed 362 r0362Den 2512 16 1 := by decide +kernel
private theorem r0362G158 : Budget r0362Packed 362 r0362Den 2528 16 1 := by decide +kernel
private theorem r0362G159 : Budget r0362Packed 362 r0362Den 2544 16 1 := by decide +kernel
private theorem r0362G160 : Budget r0362Packed 362 r0362Den 2560 16 1 := by decide +kernel
private theorem r0362G161 : Budget r0362Packed 362 r0362Den 2576 16 1 := by decide +kernel
private theorem r0362G162 : Budget r0362Packed 362 r0362Den 2592 16 1 := by decide +kernel
private theorem r0362G163 : Budget r0362Packed 362 r0362Den 2608 16 1 := by decide +kernel
private theorem r0362G164 : Budget r0362Packed 362 r0362Den 2624 16 1 := by decide +kernel
private theorem r0362G165 : Budget r0362Packed 362 r0362Den 2640 16 1 := by decide +kernel
private theorem r0362G166 : Budget r0362Packed 362 r0362Den 2656 16 1 := by decide +kernel
private theorem r0362G167 : Budget r0362Packed 362 r0362Den 2672 16 1 := by decide +kernel
private theorem r0362G168 : Budget r0362Packed 362 r0362Den 2688 16 1 := by decide +kernel
private theorem r0362G169 : Budget r0362Packed 362 r0362Den 2704 4 0 := by decide +kernel
private theorem r0362S2304N32 : Budget r0362Packed 362 r0362Den 2304 32 4 := @join r0362Packed 362 r0362Den 2304 16 16 2 2 r0362G144 r0362G145
private theorem r0362S2336N32 : Budget r0362Packed 362 r0362Den 2336 32 2 := @join r0362Packed 362 r0362Den 2336 16 16 1 1 r0362G146 r0362G147
private theorem r0362S2368N32 : Budget r0362Packed 362 r0362Den 2368 32 2 := @join r0362Packed 362 r0362Den 2368 16 16 1 1 r0362G148 r0362G149
private theorem r0362S2400N32 : Budget r0362Packed 362 r0362Den 2400 32 2 := @join r0362Packed 362 r0362Den 2400 16 16 1 1 r0362G150 r0362G151
private theorem r0362S2432N32 : Budget r0362Packed 362 r0362Den 2432 32 2 := @join r0362Packed 362 r0362Den 2432 16 16 1 1 r0362G152 r0362G153
private theorem r0362S2464N32 : Budget r0362Packed 362 r0362Den 2464 32 2 := @join r0362Packed 362 r0362Den 2464 16 16 1 1 r0362G154 r0362G155
private theorem r0362S2496N32 : Budget r0362Packed 362 r0362Den 2496 32 2 := @join r0362Packed 362 r0362Den 2496 16 16 1 1 r0362G156 r0362G157
private theorem r0362S2528N32 : Budget r0362Packed 362 r0362Den 2528 32 2 := @join r0362Packed 362 r0362Den 2528 16 16 1 1 r0362G158 r0362G159
private theorem r0362S2560N32 : Budget r0362Packed 362 r0362Den 2560 32 2 := @join r0362Packed 362 r0362Den 2560 16 16 1 1 r0362G160 r0362G161
private theorem r0362S2592N32 : Budget r0362Packed 362 r0362Den 2592 32 2 := @join r0362Packed 362 r0362Den 2592 16 16 1 1 r0362G162 r0362G163
private theorem r0362S2624N32 : Budget r0362Packed 362 r0362Den 2624 32 2 := @join r0362Packed 362 r0362Den 2624 16 16 1 1 r0362G164 r0362G165
private theorem r0362S2656N32 : Budget r0362Packed 362 r0362Den 2656 32 2 := @join r0362Packed 362 r0362Den 2656 16 16 1 1 r0362G166 r0362G167
private theorem r0362S2688N20 : Budget r0362Packed 362 r0362Den 2688 20 1 := @join r0362Packed 362 r0362Den 2688 16 4 1 0 r0362G168 r0362G169
private theorem r0362S2304N64 : Budget r0362Packed 362 r0362Den 2304 64 6 := @join r0362Packed 362 r0362Den 2304 32 32 4 2 r0362S2304N32 r0362S2336N32
private theorem r0362S2368N64 : Budget r0362Packed 362 r0362Den 2368 64 4 := @join r0362Packed 362 r0362Den 2368 32 32 2 2 r0362S2368N32 r0362S2400N32
private theorem r0362S2432N64 : Budget r0362Packed 362 r0362Den 2432 64 4 := @join r0362Packed 362 r0362Den 2432 32 32 2 2 r0362S2432N32 r0362S2464N32
private theorem r0362S2496N64 : Budget r0362Packed 362 r0362Den 2496 64 4 := @join r0362Packed 362 r0362Den 2496 32 32 2 2 r0362S2496N32 r0362S2528N32
private theorem r0362S2560N64 : Budget r0362Packed 362 r0362Den 2560 64 4 := @join r0362Packed 362 r0362Den 2560 32 32 2 2 r0362S2560N32 r0362S2592N32
private theorem r0362S2624N64 : Budget r0362Packed 362 r0362Den 2624 64 4 := @join r0362Packed 362 r0362Den 2624 32 32 2 2 r0362S2624N32 r0362S2656N32
private theorem r0362S2304N128 : Budget r0362Packed 362 r0362Den 2304 128 10 := @join r0362Packed 362 r0362Den 2304 64 64 6 4 r0362S2304N64 r0362S2368N64
private theorem r0362S2432N128 : Budget r0362Packed 362 r0362Den 2432 128 8 := @join r0362Packed 362 r0362Den 2432 64 64 4 4 r0362S2432N64 r0362S2496N64
private theorem r0362S2560N128 : Budget r0362Packed 362 r0362Den 2560 128 8 := @join r0362Packed 362 r0362Den 2560 64 64 4 4 r0362S2560N64 r0362S2624N64
private theorem r0362S2304N256 : Budget r0362Packed 362 r0362Den 2304 256 18 := @join r0362Packed 362 r0362Den 2304 128 128 10 8 r0362S2304N128 r0362S2432N128
private theorem r0362S2560N148 : Budget r0362Packed 362 r0362Den 2560 148 9 := @join r0362Packed 362 r0362Den 2560 128 20 8 1 r0362S2560N128 r0362S2688N20
private theorem r0362S2304N404 : Budget r0362Packed 362 r0362Den 2304 404 27 := @join r0362Packed 362 r0362Den 2304 256 148 18 9 r0362S2304N256 r0362S2560N148
theorem r0362Part3 : Budget r0362Packed 362 r0362Den 2304 404 27 := r0362S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
