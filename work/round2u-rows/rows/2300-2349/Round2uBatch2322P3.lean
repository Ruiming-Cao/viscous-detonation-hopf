import Round2uBatch2322Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2322G144 : Budget r2322Packed 2322 r2322Den 2304 16 35 := by decide +kernel
private theorem r2322G145 : Budget r2322Packed 2322 r2322Den 2320 16 40 := by decide +kernel
private theorem r2322G146 : Budget r2322Packed 2322 r2322Den 2336 16 28 := by decide +kernel
private theorem r2322G147 : Budget r2322Packed 2322 r2322Den 2352 16 16 := by decide +kernel
private theorem r2322G148 : Budget r2322Packed 2322 r2322Den 2368 16 21 := by decide +kernel
private theorem r2322G149 : Budget r2322Packed 2322 r2322Den 2384 16 10 := by decide +kernel
private theorem r2322G150 : Budget r2322Packed 2322 r2322Den 2400 16 10 := by decide +kernel
private theorem r2322G151 : Budget r2322Packed 2322 r2322Den 2416 16 5 := by decide +kernel
private theorem r2322G152 : Budget r2322Packed 2322 r2322Den 2432 16 6 := by decide +kernel
private theorem r2322G153 : Budget r2322Packed 2322 r2322Den 2448 16 6 := by decide +kernel
private theorem r2322G154 : Budget r2322Packed 2322 r2322Den 2464 16 3 := by decide +kernel
private theorem r2322G155 : Budget r2322Packed 2322 r2322Den 2480 16 2 := by decide +kernel
private theorem r2322G156 : Budget r2322Packed 2322 r2322Den 2496 16 8 := by decide +kernel
private theorem r2322G157 : Budget r2322Packed 2322 r2322Den 2512 16 3 := by decide +kernel
private theorem r2322G158 : Budget r2322Packed 2322 r2322Den 2528 16 10 := by decide +kernel
private theorem r2322G159 : Budget r2322Packed 2322 r2322Den 2544 16 13 := by decide +kernel
private theorem r2322G160 : Budget r2322Packed 2322 r2322Den 2560 16 8 := by decide +kernel
private theorem r2322G161 : Budget r2322Packed 2322 r2322Den 2576 16 7 := by decide +kernel
private theorem r2322G162 : Budget r2322Packed 2322 r2322Den 2592 16 10 := by decide +kernel
private theorem r2322G163 : Budget r2322Packed 2322 r2322Den 2608 16 23 := by decide +kernel
private theorem r2322G164 : Budget r2322Packed 2322 r2322Den 2624 16 10 := by decide +kernel
private theorem r2322G165 : Budget r2322Packed 2322 r2322Den 2640 16 30 := by decide +kernel
private theorem r2322G166 : Budget r2322Packed 2322 r2322Den 2656 16 42 := by decide +kernel
private theorem r2322G167 : Budget r2322Packed 2322 r2322Den 2672 16 64 := by decide +kernel
private theorem r2322G168 : Budget r2322Packed 2322 r2322Den 2688 16 1 := by decide +kernel
private theorem r2322G169 : Budget r2322Packed 2322 r2322Den 2704 4 0 := by decide +kernel
private theorem r2322S2304N32 : Budget r2322Packed 2322 r2322Den 2304 32 75 := @join r2322Packed 2322 r2322Den 2304 16 16 35 40 r2322G144 r2322G145
private theorem r2322S2336N32 : Budget r2322Packed 2322 r2322Den 2336 32 44 := @join r2322Packed 2322 r2322Den 2336 16 16 28 16 r2322G146 r2322G147
private theorem r2322S2368N32 : Budget r2322Packed 2322 r2322Den 2368 32 31 := @join r2322Packed 2322 r2322Den 2368 16 16 21 10 r2322G148 r2322G149
private theorem r2322S2400N32 : Budget r2322Packed 2322 r2322Den 2400 32 15 := @join r2322Packed 2322 r2322Den 2400 16 16 10 5 r2322G150 r2322G151
private theorem r2322S2432N32 : Budget r2322Packed 2322 r2322Den 2432 32 12 := @join r2322Packed 2322 r2322Den 2432 16 16 6 6 r2322G152 r2322G153
private theorem r2322S2464N32 : Budget r2322Packed 2322 r2322Den 2464 32 5 := @join r2322Packed 2322 r2322Den 2464 16 16 3 2 r2322G154 r2322G155
private theorem r2322S2496N32 : Budget r2322Packed 2322 r2322Den 2496 32 11 := @join r2322Packed 2322 r2322Den 2496 16 16 8 3 r2322G156 r2322G157
private theorem r2322S2528N32 : Budget r2322Packed 2322 r2322Den 2528 32 23 := @join r2322Packed 2322 r2322Den 2528 16 16 10 13 r2322G158 r2322G159
private theorem r2322S2560N32 : Budget r2322Packed 2322 r2322Den 2560 32 15 := @join r2322Packed 2322 r2322Den 2560 16 16 8 7 r2322G160 r2322G161
private theorem r2322S2592N32 : Budget r2322Packed 2322 r2322Den 2592 32 33 := @join r2322Packed 2322 r2322Den 2592 16 16 10 23 r2322G162 r2322G163
private theorem r2322S2624N32 : Budget r2322Packed 2322 r2322Den 2624 32 40 := @join r2322Packed 2322 r2322Den 2624 16 16 10 30 r2322G164 r2322G165
private theorem r2322S2656N32 : Budget r2322Packed 2322 r2322Den 2656 32 106 := @join r2322Packed 2322 r2322Den 2656 16 16 42 64 r2322G166 r2322G167
private theorem r2322S2688N20 : Budget r2322Packed 2322 r2322Den 2688 20 1 := @join r2322Packed 2322 r2322Den 2688 16 4 1 0 r2322G168 r2322G169
private theorem r2322S2304N64 : Budget r2322Packed 2322 r2322Den 2304 64 119 := @join r2322Packed 2322 r2322Den 2304 32 32 75 44 r2322S2304N32 r2322S2336N32
private theorem r2322S2368N64 : Budget r2322Packed 2322 r2322Den 2368 64 46 := @join r2322Packed 2322 r2322Den 2368 32 32 31 15 r2322S2368N32 r2322S2400N32
private theorem r2322S2432N64 : Budget r2322Packed 2322 r2322Den 2432 64 17 := @join r2322Packed 2322 r2322Den 2432 32 32 12 5 r2322S2432N32 r2322S2464N32
private theorem r2322S2496N64 : Budget r2322Packed 2322 r2322Den 2496 64 34 := @join r2322Packed 2322 r2322Den 2496 32 32 11 23 r2322S2496N32 r2322S2528N32
private theorem r2322S2560N64 : Budget r2322Packed 2322 r2322Den 2560 64 48 := @join r2322Packed 2322 r2322Den 2560 32 32 15 33 r2322S2560N32 r2322S2592N32
private theorem r2322S2624N64 : Budget r2322Packed 2322 r2322Den 2624 64 146 := @join r2322Packed 2322 r2322Den 2624 32 32 40 106 r2322S2624N32 r2322S2656N32
private theorem r2322S2304N128 : Budget r2322Packed 2322 r2322Den 2304 128 165 := @join r2322Packed 2322 r2322Den 2304 64 64 119 46 r2322S2304N64 r2322S2368N64
private theorem r2322S2432N128 : Budget r2322Packed 2322 r2322Den 2432 128 51 := @join r2322Packed 2322 r2322Den 2432 64 64 17 34 r2322S2432N64 r2322S2496N64
private theorem r2322S2560N128 : Budget r2322Packed 2322 r2322Den 2560 128 194 := @join r2322Packed 2322 r2322Den 2560 64 64 48 146 r2322S2560N64 r2322S2624N64
private theorem r2322S2304N256 : Budget r2322Packed 2322 r2322Den 2304 256 216 := @join r2322Packed 2322 r2322Den 2304 128 128 165 51 r2322S2304N128 r2322S2432N128
private theorem r2322S2560N148 : Budget r2322Packed 2322 r2322Den 2560 148 195 := @join r2322Packed 2322 r2322Den 2560 128 20 194 1 r2322S2560N128 r2322S2688N20
private theorem r2322S2304N404 : Budget r2322Packed 2322 r2322Den 2304 404 411 := @join r2322Packed 2322 r2322Den 2304 256 148 216 195 r2322S2304N256 r2322S2560N148
theorem r2322Part3 : Budget r2322Packed 2322 r2322Den 2304 404 411 := r2322S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
