import Round2uBatch2399Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2399G144 : Budget r2399Packed 2399 r2399Den 2304 16 1 := by decide +kernel
private theorem r2399G145 : Budget r2399Packed 2399 r2399Den 2320 16 1 := by decide +kernel
private theorem r2399G146 : Budget r2399Packed 2399 r2399Den 2336 16 1 := by decide +kernel
private theorem r2399G147 : Budget r2399Packed 2399 r2399Den 2352 16 2 := by decide +kernel
private theorem r2399G148 : Budget r2399Packed 2399 r2399Den 2368 16 13 := by decide +kernel
private theorem r2399G149 : Budget r2399Packed 2399 r2399Den 2384 16 60 := by decide +kernel
private theorem r2399G150 : Budget r2399Packed 2399 r2399Den 2400 16 21 := by decide +kernel
private theorem r2399G151 : Budget r2399Packed 2399 r2399Den 2416 16 9 := by decide +kernel
private theorem r2399G152 : Budget r2399Packed 2399 r2399Den 2432 16 14 := by decide +kernel
private theorem r2399G153 : Budget r2399Packed 2399 r2399Den 2448 16 8 := by decide +kernel
private theorem r2399G154 : Budget r2399Packed 2399 r2399Den 2464 16 8 := by decide +kernel
private theorem r2399G155 : Budget r2399Packed 2399 r2399Den 2480 16 4 := by decide +kernel
private theorem r2399G156 : Budget r2399Packed 2399 r2399Den 2496 16 5 := by decide +kernel
private theorem r2399G157 : Budget r2399Packed 2399 r2399Den 2512 16 12 := by decide +kernel
private theorem r2399G158 : Budget r2399Packed 2399 r2399Den 2528 16 21 := by decide +kernel
private theorem r2399G159 : Budget r2399Packed 2399 r2399Den 2544 16 22 := by decide +kernel
private theorem r2399G160 : Budget r2399Packed 2399 r2399Den 2560 16 27 := by decide +kernel
private theorem r2399G161 : Budget r2399Packed 2399 r2399Den 2576 16 17 := by decide +kernel
private theorem r2399G162 : Budget r2399Packed 2399 r2399Den 2592 16 25 := by decide +kernel
private theorem r2399G163 : Budget r2399Packed 2399 r2399Den 2608 16 72 := by decide +kernel
private theorem r2399G164 : Budget r2399Packed 2399 r2399Den 2624 16 45 := by decide +kernel
private theorem r2399G165 : Budget r2399Packed 2399 r2399Den 2640 16 58 := by decide +kernel
private theorem r2399G166 : Budget r2399Packed 2399 r2399Den 2656 16 69 := by decide +kernel
private theorem r2399G167 : Budget r2399Packed 2399 r2399Den 2672 16 102 := by decide +kernel
private theorem r2399G168 : Budget r2399Packed 2399 r2399Den 2688 16 2 := by decide +kernel
private theorem r2399G169 : Budget r2399Packed 2399 r2399Den 2704 4 0 := by decide +kernel
private theorem r2399S2304N32 : Budget r2399Packed 2399 r2399Den 2304 32 2 := @join r2399Packed 2399 r2399Den 2304 16 16 1 1 r2399G144 r2399G145
private theorem r2399S2336N32 : Budget r2399Packed 2399 r2399Den 2336 32 3 := @join r2399Packed 2399 r2399Den 2336 16 16 1 2 r2399G146 r2399G147
private theorem r2399S2368N32 : Budget r2399Packed 2399 r2399Den 2368 32 73 := @join r2399Packed 2399 r2399Den 2368 16 16 13 60 r2399G148 r2399G149
private theorem r2399S2400N32 : Budget r2399Packed 2399 r2399Den 2400 32 30 := @join r2399Packed 2399 r2399Den 2400 16 16 21 9 r2399G150 r2399G151
private theorem r2399S2432N32 : Budget r2399Packed 2399 r2399Den 2432 32 22 := @join r2399Packed 2399 r2399Den 2432 16 16 14 8 r2399G152 r2399G153
private theorem r2399S2464N32 : Budget r2399Packed 2399 r2399Den 2464 32 12 := @join r2399Packed 2399 r2399Den 2464 16 16 8 4 r2399G154 r2399G155
private theorem r2399S2496N32 : Budget r2399Packed 2399 r2399Den 2496 32 17 := @join r2399Packed 2399 r2399Den 2496 16 16 5 12 r2399G156 r2399G157
private theorem r2399S2528N32 : Budget r2399Packed 2399 r2399Den 2528 32 43 := @join r2399Packed 2399 r2399Den 2528 16 16 21 22 r2399G158 r2399G159
private theorem r2399S2560N32 : Budget r2399Packed 2399 r2399Den 2560 32 44 := @join r2399Packed 2399 r2399Den 2560 16 16 27 17 r2399G160 r2399G161
private theorem r2399S2592N32 : Budget r2399Packed 2399 r2399Den 2592 32 97 := @join r2399Packed 2399 r2399Den 2592 16 16 25 72 r2399G162 r2399G163
private theorem r2399S2624N32 : Budget r2399Packed 2399 r2399Den 2624 32 103 := @join r2399Packed 2399 r2399Den 2624 16 16 45 58 r2399G164 r2399G165
private theorem r2399S2656N32 : Budget r2399Packed 2399 r2399Den 2656 32 171 := @join r2399Packed 2399 r2399Den 2656 16 16 69 102 r2399G166 r2399G167
private theorem r2399S2688N20 : Budget r2399Packed 2399 r2399Den 2688 20 2 := @join r2399Packed 2399 r2399Den 2688 16 4 2 0 r2399G168 r2399G169
private theorem r2399S2304N64 : Budget r2399Packed 2399 r2399Den 2304 64 5 := @join r2399Packed 2399 r2399Den 2304 32 32 2 3 r2399S2304N32 r2399S2336N32
private theorem r2399S2368N64 : Budget r2399Packed 2399 r2399Den 2368 64 103 := @join r2399Packed 2399 r2399Den 2368 32 32 73 30 r2399S2368N32 r2399S2400N32
private theorem r2399S2432N64 : Budget r2399Packed 2399 r2399Den 2432 64 34 := @join r2399Packed 2399 r2399Den 2432 32 32 22 12 r2399S2432N32 r2399S2464N32
private theorem r2399S2496N64 : Budget r2399Packed 2399 r2399Den 2496 64 60 := @join r2399Packed 2399 r2399Den 2496 32 32 17 43 r2399S2496N32 r2399S2528N32
private theorem r2399S2560N64 : Budget r2399Packed 2399 r2399Den 2560 64 141 := @join r2399Packed 2399 r2399Den 2560 32 32 44 97 r2399S2560N32 r2399S2592N32
private theorem r2399S2624N64 : Budget r2399Packed 2399 r2399Den 2624 64 274 := @join r2399Packed 2399 r2399Den 2624 32 32 103 171 r2399S2624N32 r2399S2656N32
private theorem r2399S2304N128 : Budget r2399Packed 2399 r2399Den 2304 128 108 := @join r2399Packed 2399 r2399Den 2304 64 64 5 103 r2399S2304N64 r2399S2368N64
private theorem r2399S2432N128 : Budget r2399Packed 2399 r2399Den 2432 128 94 := @join r2399Packed 2399 r2399Den 2432 64 64 34 60 r2399S2432N64 r2399S2496N64
private theorem r2399S2560N128 : Budget r2399Packed 2399 r2399Den 2560 128 415 := @join r2399Packed 2399 r2399Den 2560 64 64 141 274 r2399S2560N64 r2399S2624N64
private theorem r2399S2304N256 : Budget r2399Packed 2399 r2399Den 2304 256 202 := @join r2399Packed 2399 r2399Den 2304 128 128 108 94 r2399S2304N128 r2399S2432N128
private theorem r2399S2560N148 : Budget r2399Packed 2399 r2399Den 2560 148 417 := @join r2399Packed 2399 r2399Den 2560 128 20 415 2 r2399S2560N128 r2399S2688N20
private theorem r2399S2304N404 : Budget r2399Packed 2399 r2399Den 2304 404 619 := @join r2399Packed 2399 r2399Den 2304 256 148 202 417 r2399S2304N256 r2399S2560N148
theorem r2399Part3 : Budget r2399Packed 2399 r2399Den 2304 404 619 := r2399S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
