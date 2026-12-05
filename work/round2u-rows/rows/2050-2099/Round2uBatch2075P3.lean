import Round2uBatch2075Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2075G144 : Budget r2075Packed 2075 r2075Den 2304 16 1 := by decide +kernel
private theorem r2075G145 : Budget r2075Packed 2075 r2075Den 2320 16 1 := by decide +kernel
private theorem r2075G146 : Budget r2075Packed 2075 r2075Den 2336 16 1 := by decide +kernel
private theorem r2075G147 : Budget r2075Packed 2075 r2075Den 2352 16 1 := by decide +kernel
private theorem r2075G148 : Budget r2075Packed 2075 r2075Den 2368 16 1 := by decide +kernel
private theorem r2075G149 : Budget r2075Packed 2075 r2075Den 2384 16 1 := by decide +kernel
private theorem r2075G150 : Budget r2075Packed 2075 r2075Den 2400 16 1 := by decide +kernel
private theorem r2075G151 : Budget r2075Packed 2075 r2075Den 2416 16 1 := by decide +kernel
private theorem r2075G152 : Budget r2075Packed 2075 r2075Den 2432 16 1 := by decide +kernel
private theorem r2075G153 : Budget r2075Packed 2075 r2075Den 2448 16 1 := by decide +kernel
private theorem r2075G154 : Budget r2075Packed 2075 r2075Den 2464 16 1 := by decide +kernel
private theorem r2075G155 : Budget r2075Packed 2075 r2075Den 2480 16 1 := by decide +kernel
private theorem r2075G156 : Budget r2075Packed 2075 r2075Den 2496 16 1 := by decide +kernel
private theorem r2075G157 : Budget r2075Packed 2075 r2075Den 2512 16 1 := by decide +kernel
private theorem r2075G158 : Budget r2075Packed 2075 r2075Den 2528 16 1 := by decide +kernel
private theorem r2075G159 : Budget r2075Packed 2075 r2075Den 2544 16 1 := by decide +kernel
private theorem r2075G160 : Budget r2075Packed 2075 r2075Den 2560 16 1 := by decide +kernel
private theorem r2075G161 : Budget r2075Packed 2075 r2075Den 2576 16 1 := by decide +kernel
private theorem r2075G162 : Budget r2075Packed 2075 r2075Den 2592 16 1 := by decide +kernel
private theorem r2075G163 : Budget r2075Packed 2075 r2075Den 2608 16 1 := by decide +kernel
private theorem r2075G164 : Budget r2075Packed 2075 r2075Den 2624 16 1 := by decide +kernel
private theorem r2075G165 : Budget r2075Packed 2075 r2075Den 2640 16 1 := by decide +kernel
private theorem r2075G166 : Budget r2075Packed 2075 r2075Den 2656 16 1 := by decide +kernel
private theorem r2075G167 : Budget r2075Packed 2075 r2075Den 2672 16 1 := by decide +kernel
private theorem r2075G168 : Budget r2075Packed 2075 r2075Den 2688 16 1 := by decide +kernel
private theorem r2075G169 : Budget r2075Packed 2075 r2075Den 2704 4 0 := by decide +kernel
private theorem r2075S2304N32 : Budget r2075Packed 2075 r2075Den 2304 32 2 := @join r2075Packed 2075 r2075Den 2304 16 16 1 1 r2075G144 r2075G145
private theorem r2075S2336N32 : Budget r2075Packed 2075 r2075Den 2336 32 2 := @join r2075Packed 2075 r2075Den 2336 16 16 1 1 r2075G146 r2075G147
private theorem r2075S2368N32 : Budget r2075Packed 2075 r2075Den 2368 32 2 := @join r2075Packed 2075 r2075Den 2368 16 16 1 1 r2075G148 r2075G149
private theorem r2075S2400N32 : Budget r2075Packed 2075 r2075Den 2400 32 2 := @join r2075Packed 2075 r2075Den 2400 16 16 1 1 r2075G150 r2075G151
private theorem r2075S2432N32 : Budget r2075Packed 2075 r2075Den 2432 32 2 := @join r2075Packed 2075 r2075Den 2432 16 16 1 1 r2075G152 r2075G153
private theorem r2075S2464N32 : Budget r2075Packed 2075 r2075Den 2464 32 2 := @join r2075Packed 2075 r2075Den 2464 16 16 1 1 r2075G154 r2075G155
private theorem r2075S2496N32 : Budget r2075Packed 2075 r2075Den 2496 32 2 := @join r2075Packed 2075 r2075Den 2496 16 16 1 1 r2075G156 r2075G157
private theorem r2075S2528N32 : Budget r2075Packed 2075 r2075Den 2528 32 2 := @join r2075Packed 2075 r2075Den 2528 16 16 1 1 r2075G158 r2075G159
private theorem r2075S2560N32 : Budget r2075Packed 2075 r2075Den 2560 32 2 := @join r2075Packed 2075 r2075Den 2560 16 16 1 1 r2075G160 r2075G161
private theorem r2075S2592N32 : Budget r2075Packed 2075 r2075Den 2592 32 2 := @join r2075Packed 2075 r2075Den 2592 16 16 1 1 r2075G162 r2075G163
private theorem r2075S2624N32 : Budget r2075Packed 2075 r2075Den 2624 32 2 := @join r2075Packed 2075 r2075Den 2624 16 16 1 1 r2075G164 r2075G165
private theorem r2075S2656N32 : Budget r2075Packed 2075 r2075Den 2656 32 2 := @join r2075Packed 2075 r2075Den 2656 16 16 1 1 r2075G166 r2075G167
private theorem r2075S2688N20 : Budget r2075Packed 2075 r2075Den 2688 20 1 := @join r2075Packed 2075 r2075Den 2688 16 4 1 0 r2075G168 r2075G169
private theorem r2075S2304N64 : Budget r2075Packed 2075 r2075Den 2304 64 4 := @join r2075Packed 2075 r2075Den 2304 32 32 2 2 r2075S2304N32 r2075S2336N32
private theorem r2075S2368N64 : Budget r2075Packed 2075 r2075Den 2368 64 4 := @join r2075Packed 2075 r2075Den 2368 32 32 2 2 r2075S2368N32 r2075S2400N32
private theorem r2075S2432N64 : Budget r2075Packed 2075 r2075Den 2432 64 4 := @join r2075Packed 2075 r2075Den 2432 32 32 2 2 r2075S2432N32 r2075S2464N32
private theorem r2075S2496N64 : Budget r2075Packed 2075 r2075Den 2496 64 4 := @join r2075Packed 2075 r2075Den 2496 32 32 2 2 r2075S2496N32 r2075S2528N32
private theorem r2075S2560N64 : Budget r2075Packed 2075 r2075Den 2560 64 4 := @join r2075Packed 2075 r2075Den 2560 32 32 2 2 r2075S2560N32 r2075S2592N32
private theorem r2075S2624N64 : Budget r2075Packed 2075 r2075Den 2624 64 4 := @join r2075Packed 2075 r2075Den 2624 32 32 2 2 r2075S2624N32 r2075S2656N32
private theorem r2075S2304N128 : Budget r2075Packed 2075 r2075Den 2304 128 8 := @join r2075Packed 2075 r2075Den 2304 64 64 4 4 r2075S2304N64 r2075S2368N64
private theorem r2075S2432N128 : Budget r2075Packed 2075 r2075Den 2432 128 8 := @join r2075Packed 2075 r2075Den 2432 64 64 4 4 r2075S2432N64 r2075S2496N64
private theorem r2075S2560N128 : Budget r2075Packed 2075 r2075Den 2560 128 8 := @join r2075Packed 2075 r2075Den 2560 64 64 4 4 r2075S2560N64 r2075S2624N64
private theorem r2075S2304N256 : Budget r2075Packed 2075 r2075Den 2304 256 16 := @join r2075Packed 2075 r2075Den 2304 128 128 8 8 r2075S2304N128 r2075S2432N128
private theorem r2075S2560N148 : Budget r2075Packed 2075 r2075Den 2560 148 9 := @join r2075Packed 2075 r2075Den 2560 128 20 8 1 r2075S2560N128 r2075S2688N20
private theorem r2075S2304N404 : Budget r2075Packed 2075 r2075Den 2304 404 25 := @join r2075Packed 2075 r2075Den 2304 256 148 16 9 r2075S2304N256 r2075S2560N148
theorem r2075Part3 : Budget r2075Packed 2075 r2075Den 2304 404 25 := r2075S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
