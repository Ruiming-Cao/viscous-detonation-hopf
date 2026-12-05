import Round2uBatch2405Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2405G144 : Budget r2405Packed 2405 r2405Den 2304 16 1 := by decide +kernel
private theorem r2405G145 : Budget r2405Packed 2405 r2405Den 2320 16 1 := by decide +kernel
private theorem r2405G146 : Budget r2405Packed 2405 r2405Den 2336 16 1 := by decide +kernel
private theorem r2405G147 : Budget r2405Packed 2405 r2405Den 2352 16 1 := by decide +kernel
private theorem r2405G148 : Budget r2405Packed 2405 r2405Den 2368 16 2 := by decide +kernel
private theorem r2405G149 : Budget r2405Packed 2405 r2405Den 2384 16 44 := by decide +kernel
private theorem r2405G150 : Budget r2405Packed 2405 r2405Den 2400 16 31 := by decide +kernel
private theorem r2405G151 : Budget r2405Packed 2405 r2405Den 2416 16 33 := by decide +kernel
private theorem r2405G152 : Budget r2405Packed 2405 r2405Den 2432 16 31 := by decide +kernel
private theorem r2405G153 : Budget r2405Packed 2405 r2405Den 2448 16 24 := by decide +kernel
private theorem r2405G154 : Budget r2405Packed 2405 r2405Den 2464 16 17 := by decide +kernel
private theorem r2405G155 : Budget r2405Packed 2405 r2405Den 2480 16 11 := by decide +kernel
private theorem r2405G156 : Budget r2405Packed 2405 r2405Den 2496 16 22 := by decide +kernel
private theorem r2405G157 : Budget r2405Packed 2405 r2405Den 2512 16 25 := by decide +kernel
private theorem r2405G158 : Budget r2405Packed 2405 r2405Den 2528 16 42 := by decide +kernel
private theorem r2405G159 : Budget r2405Packed 2405 r2405Den 2544 16 36 := by decide +kernel
private theorem r2405G160 : Budget r2405Packed 2405 r2405Den 2560 16 32 := by decide +kernel
private theorem r2405G161 : Budget r2405Packed 2405 r2405Den 2576 16 46 := by decide +kernel
private theorem r2405G162 : Budget r2405Packed 2405 r2405Den 2592 16 61 := by decide +kernel
private theorem r2405G163 : Budget r2405Packed 2405 r2405Den 2608 16 77 := by decide +kernel
private theorem r2405G164 : Budget r2405Packed 2405 r2405Den 2624 16 67 := by decide +kernel
private theorem r2405G165 : Budget r2405Packed 2405 r2405Den 2640 16 158 := by decide +kernel
private theorem r2405G166 : Budget r2405Packed 2405 r2405Den 2656 16 182 := by decide +kernel
private theorem r2405G167 : Budget r2405Packed 2405 r2405Den 2672 16 190 := by decide +kernel
private theorem r2405G168 : Budget r2405Packed 2405 r2405Den 2688 16 4 := by decide +kernel
private theorem r2405G169 : Budget r2405Packed 2405 r2405Den 2704 4 0 := by decide +kernel
private theorem r2405S2304N32 : Budget r2405Packed 2405 r2405Den 2304 32 2 := @join r2405Packed 2405 r2405Den 2304 16 16 1 1 r2405G144 r2405G145
private theorem r2405S2336N32 : Budget r2405Packed 2405 r2405Den 2336 32 2 := @join r2405Packed 2405 r2405Den 2336 16 16 1 1 r2405G146 r2405G147
private theorem r2405S2368N32 : Budget r2405Packed 2405 r2405Den 2368 32 46 := @join r2405Packed 2405 r2405Den 2368 16 16 2 44 r2405G148 r2405G149
private theorem r2405S2400N32 : Budget r2405Packed 2405 r2405Den 2400 32 64 := @join r2405Packed 2405 r2405Den 2400 16 16 31 33 r2405G150 r2405G151
private theorem r2405S2432N32 : Budget r2405Packed 2405 r2405Den 2432 32 55 := @join r2405Packed 2405 r2405Den 2432 16 16 31 24 r2405G152 r2405G153
private theorem r2405S2464N32 : Budget r2405Packed 2405 r2405Den 2464 32 28 := @join r2405Packed 2405 r2405Den 2464 16 16 17 11 r2405G154 r2405G155
private theorem r2405S2496N32 : Budget r2405Packed 2405 r2405Den 2496 32 47 := @join r2405Packed 2405 r2405Den 2496 16 16 22 25 r2405G156 r2405G157
private theorem r2405S2528N32 : Budget r2405Packed 2405 r2405Den 2528 32 78 := @join r2405Packed 2405 r2405Den 2528 16 16 42 36 r2405G158 r2405G159
private theorem r2405S2560N32 : Budget r2405Packed 2405 r2405Den 2560 32 78 := @join r2405Packed 2405 r2405Den 2560 16 16 32 46 r2405G160 r2405G161
private theorem r2405S2592N32 : Budget r2405Packed 2405 r2405Den 2592 32 138 := @join r2405Packed 2405 r2405Den 2592 16 16 61 77 r2405G162 r2405G163
private theorem r2405S2624N32 : Budget r2405Packed 2405 r2405Den 2624 32 225 := @join r2405Packed 2405 r2405Den 2624 16 16 67 158 r2405G164 r2405G165
private theorem r2405S2656N32 : Budget r2405Packed 2405 r2405Den 2656 32 372 := @join r2405Packed 2405 r2405Den 2656 16 16 182 190 r2405G166 r2405G167
private theorem r2405S2688N20 : Budget r2405Packed 2405 r2405Den 2688 20 4 := @join r2405Packed 2405 r2405Den 2688 16 4 4 0 r2405G168 r2405G169
private theorem r2405S2304N64 : Budget r2405Packed 2405 r2405Den 2304 64 4 := @join r2405Packed 2405 r2405Den 2304 32 32 2 2 r2405S2304N32 r2405S2336N32
private theorem r2405S2368N64 : Budget r2405Packed 2405 r2405Den 2368 64 110 := @join r2405Packed 2405 r2405Den 2368 32 32 46 64 r2405S2368N32 r2405S2400N32
private theorem r2405S2432N64 : Budget r2405Packed 2405 r2405Den 2432 64 83 := @join r2405Packed 2405 r2405Den 2432 32 32 55 28 r2405S2432N32 r2405S2464N32
private theorem r2405S2496N64 : Budget r2405Packed 2405 r2405Den 2496 64 125 := @join r2405Packed 2405 r2405Den 2496 32 32 47 78 r2405S2496N32 r2405S2528N32
private theorem r2405S2560N64 : Budget r2405Packed 2405 r2405Den 2560 64 216 := @join r2405Packed 2405 r2405Den 2560 32 32 78 138 r2405S2560N32 r2405S2592N32
private theorem r2405S2624N64 : Budget r2405Packed 2405 r2405Den 2624 64 597 := @join r2405Packed 2405 r2405Den 2624 32 32 225 372 r2405S2624N32 r2405S2656N32
private theorem r2405S2304N128 : Budget r2405Packed 2405 r2405Den 2304 128 114 := @join r2405Packed 2405 r2405Den 2304 64 64 4 110 r2405S2304N64 r2405S2368N64
private theorem r2405S2432N128 : Budget r2405Packed 2405 r2405Den 2432 128 208 := @join r2405Packed 2405 r2405Den 2432 64 64 83 125 r2405S2432N64 r2405S2496N64
private theorem r2405S2560N128 : Budget r2405Packed 2405 r2405Den 2560 128 813 := @join r2405Packed 2405 r2405Den 2560 64 64 216 597 r2405S2560N64 r2405S2624N64
private theorem r2405S2304N256 : Budget r2405Packed 2405 r2405Den 2304 256 322 := @join r2405Packed 2405 r2405Den 2304 128 128 114 208 r2405S2304N128 r2405S2432N128
private theorem r2405S2560N148 : Budget r2405Packed 2405 r2405Den 2560 148 817 := @join r2405Packed 2405 r2405Den 2560 128 20 813 4 r2405S2560N128 r2405S2688N20
private theorem r2405S2304N404 : Budget r2405Packed 2405 r2405Den 2304 404 1139 := @join r2405Packed 2405 r2405Den 2304 256 148 322 817 r2405S2304N256 r2405S2560N148
theorem r2405Part3 : Budget r2405Packed 2405 r2405Den 2304 404 1139 := r2405S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
