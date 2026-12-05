import Round2uBatch2344Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2344G144 : Budget r2344Packed 2344 r2344Den 2304 16 1 := by decide +kernel
private theorem r2344G145 : Budget r2344Packed 2344 r2344Den 2320 16 2 := by decide +kernel
private theorem r2344G146 : Budget r2344Packed 2344 r2344Den 2336 16 8 := by decide +kernel
private theorem r2344G147 : Budget r2344Packed 2344 r2344Den 2352 16 9 := by decide +kernel
private theorem r2344G148 : Budget r2344Packed 2344 r2344Den 2368 16 6 := by decide +kernel
private theorem r2344G149 : Budget r2344Packed 2344 r2344Den 2384 16 4 := by decide +kernel
private theorem r2344G150 : Budget r2344Packed 2344 r2344Den 2400 16 5 := by decide +kernel
private theorem r2344G151 : Budget r2344Packed 2344 r2344Den 2416 16 3 := by decide +kernel
private theorem r2344G152 : Budget r2344Packed 2344 r2344Den 2432 16 2 := by decide +kernel
private theorem r2344G153 : Budget r2344Packed 2344 r2344Den 2448 16 2 := by decide +kernel
private theorem r2344G154 : Budget r2344Packed 2344 r2344Den 2464 16 2 := by decide +kernel
private theorem r2344G155 : Budget r2344Packed 2344 r2344Den 2480 16 2 := by decide +kernel
private theorem r2344G156 : Budget r2344Packed 2344 r2344Den 2496 16 3 := by decide +kernel
private theorem r2344G157 : Budget r2344Packed 2344 r2344Den 2512 16 2 := by decide +kernel
private theorem r2344G158 : Budget r2344Packed 2344 r2344Den 2528 16 3 := by decide +kernel
private theorem r2344G159 : Budget r2344Packed 2344 r2344Den 2544 16 5 := by decide +kernel
private theorem r2344G160 : Budget r2344Packed 2344 r2344Den 2560 16 4 := by decide +kernel
private theorem r2344G161 : Budget r2344Packed 2344 r2344Den 2576 16 7 := by decide +kernel
private theorem r2344G162 : Budget r2344Packed 2344 r2344Den 2592 16 9 := by decide +kernel
private theorem r2344G163 : Budget r2344Packed 2344 r2344Den 2608 16 10 := by decide +kernel
private theorem r2344G164 : Budget r2344Packed 2344 r2344Den 2624 16 14 := by decide +kernel
private theorem r2344G165 : Budget r2344Packed 2344 r2344Den 2640 16 10 := by decide +kernel
private theorem r2344G166 : Budget r2344Packed 2344 r2344Den 2656 16 20 := by decide +kernel
private theorem r2344G167 : Budget r2344Packed 2344 r2344Den 2672 16 20 := by decide +kernel
private theorem r2344G168 : Budget r2344Packed 2344 r2344Den 2688 16 1 := by decide +kernel
private theorem r2344G169 : Budget r2344Packed 2344 r2344Den 2704 4 0 := by decide +kernel
private theorem r2344S2304N32 : Budget r2344Packed 2344 r2344Den 2304 32 3 := @join r2344Packed 2344 r2344Den 2304 16 16 1 2 r2344G144 r2344G145
private theorem r2344S2336N32 : Budget r2344Packed 2344 r2344Den 2336 32 17 := @join r2344Packed 2344 r2344Den 2336 16 16 8 9 r2344G146 r2344G147
private theorem r2344S2368N32 : Budget r2344Packed 2344 r2344Den 2368 32 10 := @join r2344Packed 2344 r2344Den 2368 16 16 6 4 r2344G148 r2344G149
private theorem r2344S2400N32 : Budget r2344Packed 2344 r2344Den 2400 32 8 := @join r2344Packed 2344 r2344Den 2400 16 16 5 3 r2344G150 r2344G151
private theorem r2344S2432N32 : Budget r2344Packed 2344 r2344Den 2432 32 4 := @join r2344Packed 2344 r2344Den 2432 16 16 2 2 r2344G152 r2344G153
private theorem r2344S2464N32 : Budget r2344Packed 2344 r2344Den 2464 32 4 := @join r2344Packed 2344 r2344Den 2464 16 16 2 2 r2344G154 r2344G155
private theorem r2344S2496N32 : Budget r2344Packed 2344 r2344Den 2496 32 5 := @join r2344Packed 2344 r2344Den 2496 16 16 3 2 r2344G156 r2344G157
private theorem r2344S2528N32 : Budget r2344Packed 2344 r2344Den 2528 32 8 := @join r2344Packed 2344 r2344Den 2528 16 16 3 5 r2344G158 r2344G159
private theorem r2344S2560N32 : Budget r2344Packed 2344 r2344Den 2560 32 11 := @join r2344Packed 2344 r2344Den 2560 16 16 4 7 r2344G160 r2344G161
private theorem r2344S2592N32 : Budget r2344Packed 2344 r2344Den 2592 32 19 := @join r2344Packed 2344 r2344Den 2592 16 16 9 10 r2344G162 r2344G163
private theorem r2344S2624N32 : Budget r2344Packed 2344 r2344Den 2624 32 24 := @join r2344Packed 2344 r2344Den 2624 16 16 14 10 r2344G164 r2344G165
private theorem r2344S2656N32 : Budget r2344Packed 2344 r2344Den 2656 32 40 := @join r2344Packed 2344 r2344Den 2656 16 16 20 20 r2344G166 r2344G167
private theorem r2344S2688N20 : Budget r2344Packed 2344 r2344Den 2688 20 1 := @join r2344Packed 2344 r2344Den 2688 16 4 1 0 r2344G168 r2344G169
private theorem r2344S2304N64 : Budget r2344Packed 2344 r2344Den 2304 64 20 := @join r2344Packed 2344 r2344Den 2304 32 32 3 17 r2344S2304N32 r2344S2336N32
private theorem r2344S2368N64 : Budget r2344Packed 2344 r2344Den 2368 64 18 := @join r2344Packed 2344 r2344Den 2368 32 32 10 8 r2344S2368N32 r2344S2400N32
private theorem r2344S2432N64 : Budget r2344Packed 2344 r2344Den 2432 64 8 := @join r2344Packed 2344 r2344Den 2432 32 32 4 4 r2344S2432N32 r2344S2464N32
private theorem r2344S2496N64 : Budget r2344Packed 2344 r2344Den 2496 64 13 := @join r2344Packed 2344 r2344Den 2496 32 32 5 8 r2344S2496N32 r2344S2528N32
private theorem r2344S2560N64 : Budget r2344Packed 2344 r2344Den 2560 64 30 := @join r2344Packed 2344 r2344Den 2560 32 32 11 19 r2344S2560N32 r2344S2592N32
private theorem r2344S2624N64 : Budget r2344Packed 2344 r2344Den 2624 64 64 := @join r2344Packed 2344 r2344Den 2624 32 32 24 40 r2344S2624N32 r2344S2656N32
private theorem r2344S2304N128 : Budget r2344Packed 2344 r2344Den 2304 128 38 := @join r2344Packed 2344 r2344Den 2304 64 64 20 18 r2344S2304N64 r2344S2368N64
private theorem r2344S2432N128 : Budget r2344Packed 2344 r2344Den 2432 128 21 := @join r2344Packed 2344 r2344Den 2432 64 64 8 13 r2344S2432N64 r2344S2496N64
private theorem r2344S2560N128 : Budget r2344Packed 2344 r2344Den 2560 128 94 := @join r2344Packed 2344 r2344Den 2560 64 64 30 64 r2344S2560N64 r2344S2624N64
private theorem r2344S2304N256 : Budget r2344Packed 2344 r2344Den 2304 256 59 := @join r2344Packed 2344 r2344Den 2304 128 128 38 21 r2344S2304N128 r2344S2432N128
private theorem r2344S2560N148 : Budget r2344Packed 2344 r2344Den 2560 148 95 := @join r2344Packed 2344 r2344Den 2560 128 20 94 1 r2344S2560N128 r2344S2688N20
private theorem r2344S2304N404 : Budget r2344Packed 2344 r2344Den 2304 404 154 := @join r2344Packed 2344 r2344Den 2304 256 148 59 95 r2344S2304N256 r2344S2560N148
theorem r2344Part3 : Budget r2344Packed 2344 r2344Den 2304 404 154 := r2344S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
