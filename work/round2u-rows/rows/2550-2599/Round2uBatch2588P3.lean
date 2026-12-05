import Round2uBatch2588Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2588G144 : Budget r2588Packed 2588 r2588Den 2304 16 1 := by decide +kernel
private theorem r2588G145 : Budget r2588Packed 2588 r2588Den 2320 16 1 := by decide +kernel
private theorem r2588G146 : Budget r2588Packed 2588 r2588Den 2336 16 1 := by decide +kernel
private theorem r2588G147 : Budget r2588Packed 2588 r2588Den 2352 16 1 := by decide +kernel
private theorem r2588G148 : Budget r2588Packed 2588 r2588Den 2368 16 1 := by decide +kernel
private theorem r2588G149 : Budget r2588Packed 2588 r2588Den 2384 16 19 := by decide +kernel
private theorem r2588G150 : Budget r2588Packed 2588 r2588Den 2400 16 19 := by decide +kernel
private theorem r2588G151 : Budget r2588Packed 2588 r2588Den 2416 16 12 := by decide +kernel
private theorem r2588G152 : Budget r2588Packed 2588 r2588Den 2432 16 11 := by decide +kernel
private theorem r2588G153 : Budget r2588Packed 2588 r2588Den 2448 16 16 := by decide +kernel
private theorem r2588G154 : Budget r2588Packed 2588 r2588Den 2464 16 8 := by decide +kernel
private theorem r2588G155 : Budget r2588Packed 2588 r2588Den 2480 16 12 := by decide +kernel
private theorem r2588G156 : Budget r2588Packed 2588 r2588Den 2496 16 8 := by decide +kernel
private theorem r2588G157 : Budget r2588Packed 2588 r2588Den 2512 16 10 := by decide +kernel
private theorem r2588G158 : Budget r2588Packed 2588 r2588Den 2528 16 11 := by decide +kernel
private theorem r2588G159 : Budget r2588Packed 2588 r2588Den 2544 16 11 := by decide +kernel
private theorem r2588G160 : Budget r2588Packed 2588 r2588Den 2560 16 21 := by decide +kernel
private theorem r2588G161 : Budget r2588Packed 2588 r2588Den 2576 16 36 := by decide +kernel
private theorem r2588G162 : Budget r2588Packed 2588 r2588Den 2592 16 21 := by decide +kernel
private theorem r2588G163 : Budget r2588Packed 2588 r2588Den 2608 16 43 := by decide +kernel
private theorem r2588G164 : Budget r2588Packed 2588 r2588Den 2624 16 51 := by decide +kernel
private theorem r2588G165 : Budget r2588Packed 2588 r2588Den 2640 16 43 := by decide +kernel
private theorem r2588G166 : Budget r2588Packed 2588 r2588Den 2656 16 102 := by decide +kernel
private theorem r2588G167 : Budget r2588Packed 2588 r2588Den 2672 16 106 := by decide +kernel
private theorem r2588G168 : Budget r2588Packed 2588 r2588Den 2688 16 2 := by decide +kernel
private theorem r2588G169 : Budget r2588Packed 2588 r2588Den 2704 4 0 := by decide +kernel
private theorem r2588S2304N32 : Budget r2588Packed 2588 r2588Den 2304 32 2 := @join r2588Packed 2588 r2588Den 2304 16 16 1 1 r2588G144 r2588G145
private theorem r2588S2336N32 : Budget r2588Packed 2588 r2588Den 2336 32 2 := @join r2588Packed 2588 r2588Den 2336 16 16 1 1 r2588G146 r2588G147
private theorem r2588S2368N32 : Budget r2588Packed 2588 r2588Den 2368 32 20 := @join r2588Packed 2588 r2588Den 2368 16 16 1 19 r2588G148 r2588G149
private theorem r2588S2400N32 : Budget r2588Packed 2588 r2588Den 2400 32 31 := @join r2588Packed 2588 r2588Den 2400 16 16 19 12 r2588G150 r2588G151
private theorem r2588S2432N32 : Budget r2588Packed 2588 r2588Den 2432 32 27 := @join r2588Packed 2588 r2588Den 2432 16 16 11 16 r2588G152 r2588G153
private theorem r2588S2464N32 : Budget r2588Packed 2588 r2588Den 2464 32 20 := @join r2588Packed 2588 r2588Den 2464 16 16 8 12 r2588G154 r2588G155
private theorem r2588S2496N32 : Budget r2588Packed 2588 r2588Den 2496 32 18 := @join r2588Packed 2588 r2588Den 2496 16 16 8 10 r2588G156 r2588G157
private theorem r2588S2528N32 : Budget r2588Packed 2588 r2588Den 2528 32 22 := @join r2588Packed 2588 r2588Den 2528 16 16 11 11 r2588G158 r2588G159
private theorem r2588S2560N32 : Budget r2588Packed 2588 r2588Den 2560 32 57 := @join r2588Packed 2588 r2588Den 2560 16 16 21 36 r2588G160 r2588G161
private theorem r2588S2592N32 : Budget r2588Packed 2588 r2588Den 2592 32 64 := @join r2588Packed 2588 r2588Den 2592 16 16 21 43 r2588G162 r2588G163
private theorem r2588S2624N32 : Budget r2588Packed 2588 r2588Den 2624 32 94 := @join r2588Packed 2588 r2588Den 2624 16 16 51 43 r2588G164 r2588G165
private theorem r2588S2656N32 : Budget r2588Packed 2588 r2588Den 2656 32 208 := @join r2588Packed 2588 r2588Den 2656 16 16 102 106 r2588G166 r2588G167
private theorem r2588S2688N20 : Budget r2588Packed 2588 r2588Den 2688 20 2 := @join r2588Packed 2588 r2588Den 2688 16 4 2 0 r2588G168 r2588G169
private theorem r2588S2304N64 : Budget r2588Packed 2588 r2588Den 2304 64 4 := @join r2588Packed 2588 r2588Den 2304 32 32 2 2 r2588S2304N32 r2588S2336N32
private theorem r2588S2368N64 : Budget r2588Packed 2588 r2588Den 2368 64 51 := @join r2588Packed 2588 r2588Den 2368 32 32 20 31 r2588S2368N32 r2588S2400N32
private theorem r2588S2432N64 : Budget r2588Packed 2588 r2588Den 2432 64 47 := @join r2588Packed 2588 r2588Den 2432 32 32 27 20 r2588S2432N32 r2588S2464N32
private theorem r2588S2496N64 : Budget r2588Packed 2588 r2588Den 2496 64 40 := @join r2588Packed 2588 r2588Den 2496 32 32 18 22 r2588S2496N32 r2588S2528N32
private theorem r2588S2560N64 : Budget r2588Packed 2588 r2588Den 2560 64 121 := @join r2588Packed 2588 r2588Den 2560 32 32 57 64 r2588S2560N32 r2588S2592N32
private theorem r2588S2624N64 : Budget r2588Packed 2588 r2588Den 2624 64 302 := @join r2588Packed 2588 r2588Den 2624 32 32 94 208 r2588S2624N32 r2588S2656N32
private theorem r2588S2304N128 : Budget r2588Packed 2588 r2588Den 2304 128 55 := @join r2588Packed 2588 r2588Den 2304 64 64 4 51 r2588S2304N64 r2588S2368N64
private theorem r2588S2432N128 : Budget r2588Packed 2588 r2588Den 2432 128 87 := @join r2588Packed 2588 r2588Den 2432 64 64 47 40 r2588S2432N64 r2588S2496N64
private theorem r2588S2560N128 : Budget r2588Packed 2588 r2588Den 2560 128 423 := @join r2588Packed 2588 r2588Den 2560 64 64 121 302 r2588S2560N64 r2588S2624N64
private theorem r2588S2304N256 : Budget r2588Packed 2588 r2588Den 2304 256 142 := @join r2588Packed 2588 r2588Den 2304 128 128 55 87 r2588S2304N128 r2588S2432N128
private theorem r2588S2560N148 : Budget r2588Packed 2588 r2588Den 2560 148 425 := @join r2588Packed 2588 r2588Den 2560 128 20 423 2 r2588S2560N128 r2588S2688N20
private theorem r2588S2304N404 : Budget r2588Packed 2588 r2588Den 2304 404 567 := @join r2588Packed 2588 r2588Den 2304 256 148 142 425 r2588S2304N256 r2588S2560N148
theorem r2588Part3 : Budget r2588Packed 2588 r2588Den 2304 404 567 := r2588S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
